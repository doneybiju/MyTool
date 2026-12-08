New-Item -Path "C:\Tools" -ItemType Directory -Force | Out-Null

$code = @'
Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase

[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Doney Lab Control" Height="690" Width="1080"
        MinHeight="640" MinWidth="980"
        WindowStartupLocation="CenterScreen"
        Background="#060B17" Foreground="#F8FAFC"
        FontFamily="Segoe UI">
    <Window.Resources>
        <Style x:Key="NavBtn" TargetType="Button">
            <Setter Property="Background" Value="Transparent"/>
            <Setter Property="Foreground" Value="#94A3B8"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Padding" Value="14,10"/>
            <Setter Property="Margin" Value="0,3,0,3"/>
            <Setter Property="HorizontalContentAlignment" Value="Left"/>
            <Setter Property="FontSize" Value="13.5"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border Background="{TemplateBinding Background}" CornerRadius="10" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="{TemplateBinding HorizontalContentAlignment}" VerticalAlignment="Center"/>
                        </Border>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <Style x:Key="SmallActionBtn" TargetType="Button">
            <Setter Property="Background" Value="#13223E"/>
            <Setter Property="Foreground" Value="#E2E8F0"/>
            <Setter Property="BorderBrush" Value="#254173"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="Padding" Value="12,5"/>
            <Setter Property="FontSize" Value="12"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}"
                                BorderThickness="{TemplateBinding BorderThickness}" CornerRadius="8" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <Style x:Key="ModeBtn" TargetType="Button">
            <Setter Property="Foreground" Value="White"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Padding" Value="10,9"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="FontWeight" Value="Bold"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="Bd" Background="{TemplateBinding Background}" CornerRadius="9" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsEnabled" Value="False">
                                <Setter TargetName="Bd" Property="Opacity" Value="0.5"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <Style x:Key="DarkComboItem" TargetType="ComboBoxItem">
            <Setter Property="Background" Value="#0B162C"/>
            <Setter Property="Foreground" Value="#F8FAFC"/>
            <Setter Property="Padding" Value="10,7"/>
            <Setter Property="FontSize" Value="12.5"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="ComboBoxItem">
                        <Border x:Name="ItemBd" Background="{TemplateBinding Background}" Padding="{TemplateBinding Padding}" CornerRadius="6" Margin="2,1">
                            <ContentPresenter VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsHighlighted" Value="True">
                                <Setter TargetName="ItemBd" Property="Background" Value="#1D4ED8"/>
                            </Trigger>
                            <Trigger Property="IsSelected" Value="True">
                                <Setter TargetName="ItemBd" Property="Background" Value="#17387A"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <Style x:Key="DarkComboBox" TargetType="ComboBox">
            <Setter Property="Background" Value="#091326"/>
            <Setter Property="Foreground" Value="#F8FAFC"/>
            <Setter Property="BorderBrush" Value="#254173"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="FontSize" Value="12.5"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="ItemContainerStyle" Value="{StaticResource DarkComboItem}"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="ComboBox">
                        <Grid>
                            <Border x:Name="MainBd" Background="{TemplateBinding Background}"
                                    BorderBrush="{TemplateBinding BorderBrush}"
                                    BorderThickness="{TemplateBinding BorderThickness}"
                                    CornerRadius="8" Padding="10,0">
                                <Grid>
                                    <Grid.ColumnDefinitions>
                                        <ColumnDefinition Width="*"/>
                                        <ColumnDefinition Width="20"/>
                                    </Grid.ColumnDefinitions>
                                    <ContentPresenter Grid.Column="0"
                                                      Content="{TemplateBinding SelectionBoxItem}"
                                                      ContentTemplate="{TemplateBinding SelectionBoxItemTemplate}"
                                                      ContentStringFormat="{TemplateBinding SelectionBoxItemStringFormat}"
                                                      VerticalAlignment="Center"
                                                      HorizontalAlignment="Left"
                                                      IsHitTestVisible="False"/>
                                    <Path Grid.Column="1" Data="M 0 0 L 4.5 4.5 L 9 0 Z"
                                          Fill="#94A3B8" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                                </Grid>
                            </Border>
                            <ToggleButton Background="Transparent" BorderThickness="0"
                                          Focusable="False" ClickMode="Press"
                                          IsChecked="{Binding Path=IsDropDownOpen, Mode=TwoWay, RelativeSource={RelativeSource TemplatedParent}}">
                                <ToggleButton.Template>
                                    <ControlTemplate TargetType="ToggleButton">
                                        <Border Background="Transparent"/>
                                    </ControlTemplate>
                                </ToggleButton.Template>
                            </ToggleButton>
                            <Popup Name="Popup" Placement="Bottom" IsOpen="{TemplateBinding IsDropDownOpen}"
                                   AllowsTransparency="True" Focusable="False" PopupAnimation="Fade">
                                <Border Background="#0B162C" BorderBrush="#254173" BorderThickness="1"
                                        CornerRadius="8" Margin="0,4,0,0" Padding="4"
                                        MinWidth="{Binding ActualWidth, RelativeSource={RelativeSource TemplatedParent}}">
                                    <ScrollViewer MaxHeight="160" VerticalScrollBarVisibility="Auto">
                                        <StackPanel IsItemsHost="True" KeyboardNavigation.DirectionalNavigation="Contained"/>
                                    </ScrollViewer>
                                </Border>
                            </Popup>
                        </Grid>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="MainBd" Property="BorderBrush" Value="#38BDF8"/>
                            </Trigger>
                            <Trigger Property="IsEnabled" Value="False">
                                <Setter TargetName="MainBd" Property="Opacity" Value="0.5"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>
    </Window.Resources>

    <Grid>
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="210"/>
            <ColumnDefinition Width="*"/>
        </Grid.ColumnDefinitions>

        <Border Grid.Column="0" Background="#081021" BorderBrush="#132340" BorderThickness="0,0,1,0" Padding="14,18">
            <Grid>
                <Grid.RowDefinitions>
                    <RowDefinition Height="Auto"/>
                    <RowDefinition Height="Auto"/>
                    <RowDefinition Height="*"/>
                    <RowDefinition Height="Auto"/>
                </Grid.RowDefinitions>

                <StackPanel Grid.Row="0" Margin="4,0,4,18">
                    <Border Width="54" Height="54" CornerRadius="14" Background="#0F2344" BorderBrush="#2563EB" BorderThickness="1" HorizontalAlignment="Left" Margin="0,0,0,10">
                        <TextBlock Text="⚗" FontSize="24" Foreground="#38BDF8" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                    </Border>
                    <TextBlock Text="Doney Lab" FontSize="19" FontWeight="Bold" Foreground="#F8FAFC"/>
                    <TextBlock Text="Control" FontSize="19" FontWeight="Bold" Foreground="#F8FAFC" Margin="0,-3,0,4"/>
                    <TextBlock Text="Your Lab. Your Control." FontSize="11.5" Foreground="#64748B"/>
                </StackPanel>

                <StackPanel Grid.Row="1">
                    <Button x:Name="BtnNavDashboard" Style="{StaticResource NavBtn}" Content="🏠  Dashboard" Background="#1D4ED8" Foreground="White"/>
                    <Button x:Name="BtnNavSettings"  Style="{StaticResource NavBtn}" Content="⚙  Settings"/>
                    <Button x:Name="BtnNavAbout"     Style="{StaticResource NavBtn}" Content="ⓘ  About"/>
                </StackPanel>

                <Border Grid.Row="3" CornerRadius="14" Background="#0B162D" BorderBrush="#19335E" BorderThickness="1" Padding="12">
                    <StackPanel HorizontalAlignment="Center">
                        <TextBlock Text="JARVIS" FontSize="14" FontWeight="Bold" Foreground="#38BDF8" HorizontalAlignment="Center"/>
                        <TextBlock Text="Always On Your Side" FontSize="11" Foreground="#94A3B8" HorizontalAlignment="Center" Margin="0,2,0,0"/>
                    </StackPanel>
                </Border>
            </Grid>
        </Border>

        <Grid Grid.Column="1" Margin="18,14,18,10">
            <Grid.RowDefinitions>
                <RowDefinition Height="*"/>
                <RowDefinition Height="Auto"/>
            </Grid.RowDefinitions>

            <Grid x:Name="ViewDashboard" Grid.Row="0">
                <Grid.RowDefinitions>
                    <RowDefinition Height="Auto"/>
                    <RowDefinition Height="Auto"/>
                    <RowDefinition Height="Auto"/>
                    <RowDefinition Height="*"/>
                </Grid.RowDefinitions>

                <Border Grid.Row="0" Margin="0,0,0,12" Padding="4,2">
                    <StackPanel Orientation="Horizontal">
                        <Border Width="4" CornerRadius="2" Background="#38BDF8" Margin="0,2,12,2"/>
                        <StackPanel>
                            <TextBlock Text="Welcome back, Doney 👋" FontSize="22" FontWeight="Bold" Foreground="#F8FAFC"/>
                            <TextBlock Text="Manage your lab resources with ease" FontSize="12.5" Foreground="#94A3B8" Margin="0,2,0,0"/>
                        </StackPanel>
                    </StackPanel>
                </Border>

                <Grid Grid.Row="1" Margin="0,0,0,14">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition Width="*"/>
                        <ColumnDefinition Width="12"/>
                        <ColumnDefinition Width="*"/>
                        <ColumnDefinition Width="12"/>
                        <ColumnDefinition Width="*"/>
                    </Grid.ColumnDefinitions>

                    <Border Grid.Column="0" CornerRadius="14" Background="#0D1830" BorderBrush="#7E22CE" BorderThickness="1.2" Padding="14,12">
                        <Grid>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="46"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>
                            <Border Grid.Column="0" Width="38" Height="38" CornerRadius="10" Background="#241242" VerticalAlignment="Center">
                                <TextBlock Text="⬢" FontSize="18" Foreground="#C084FC" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                            </Border>
                            <StackPanel Grid.Column="1" Margin="6,0,0,0">
                                <TextBlock Text="OmniRoute" FontSize="13.5" FontWeight="SemiBold" Foreground="#E2E8F0"/>
                                <TextBlock x:Name="TxtOmniStatus" Text="● Checking..." FontSize="15.5" FontWeight="Bold" Foreground="#C084FC" Margin="0,2,0,2"/>
                                <TextBlock x:Name="TxtOmniSub" Text="Port 20128 • Model Router" FontSize="11.5" Foreground="#94A3B8"/>
                            </StackPanel>
                        </Grid>
                    </Border>

                    <Border Grid.Column="2" CornerRadius="14" Background="#0D1830" BorderBrush="#2563EB" BorderThickness="1.2" Padding="14,12">
                        <Grid>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="46"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>
                            <Border Grid.Column="0" Width="38" Height="38" CornerRadius="10" Background="#12274E" VerticalAlignment="Center">
                                <TextBlock Text="💻" FontSize="17" Foreground="#60A5FA" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                            </Border>
                            <StackPanel Grid.Column="1" Margin="6,0,0,0">
                                <TextBlock Text="Kali VM" FontSize="13.5" FontWeight="SemiBold" Foreground="#E2E8F0"/>
                                <TextBlock x:Name="TxtKaliStatus" Text="● Checking..." FontSize="15.5" FontWeight="Bold" Foreground="#60A5FA" Margin="0,2,0,2"/>
                                <TextBlock x:Name="TxtKaliSub" Text="IP: 192.168.0.113" FontSize="11.5" Foreground="#94A3B8"/>
                            </StackPanel>
                        </Grid>
                    </Border>

                    <Border Grid.Column="4" CornerRadius="14" Background="#0D1830" BorderBrush="#15803D" BorderThickness="1.2" Padding="14,12">
                        <Grid>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="46"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>
                            <Border Grid.Column="0" Width="38" Height="38" CornerRadius="10" Background="#113222" VerticalAlignment="Center">
                                <TextBlock Text="H" FontSize="18" FontWeight="Bold" Foreground="#4ADE80" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                            </Border>
                            <StackPanel Grid.Column="1" Margin="6,0,0,0">
                                <TextBlock Text="Hermes" FontSize="13.5" FontWeight="SemiBold" Foreground="#E2E8F0"/>
                                <TextBlock x:Name="TxtHermesStatus" Text="● Checking..." FontSize="15.5" FontWeight="Bold" Foreground="#4ADE80" Margin="0,2,0,2"/>
                                <TextBlock x:Name="TxtHermesSub" Text="Gateway Service" FontSize="11.5" Foreground="#94A3B8"/>
                            </StackPanel>
                        </Grid>
                    </Border>
                </Grid>

                <Grid Grid.Row="2" Margin="0,0,0,14">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition Width="1.55*"/>
                        <ColumnDefinition Width="12"/>
                        <ColumnDefinition Width="*"/>
                    </Grid.ColumnDefinitions>

                    <Border Grid.Column="0" CornerRadius="14" Background="#0C172D" BorderBrush="#1E3A68" BorderThickness="1" Padding="16,14">
                        <Grid>
                            <Grid.RowDefinitions>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="*"/>
                            </Grid.RowDefinitions>

                            <StackPanel Grid.Row="0" Margin="0,0,0,12">
                                <TextBlock Text="⚡ Power Profiles" FontSize="15" FontWeight="Bold" Foreground="#F8FAFC"/>
                                <TextBlock Text="Quick actions to manage your lab" FontSize="12" Foreground="#94A3B8"/>
                            </StackPanel>

                            <Grid Grid.Row="1">
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="12"/>
                                    <ColumnDefinition Width="*"/>
                                </Grid.ColumnDefinitions>

                                <Border Grid.Column="0" CornerRadius="12" Background="#1A0F1E" BorderBrush="#991B1B" BorderThickness="1.2" Padding="14,12">
                                    <Grid>
                                        <Grid.RowDefinitions>
                                            <RowDefinition Height="Auto"/>
                                            <RowDefinition Height="*"/>
                                            <RowDefinition Height="Auto"/>
                                        </Grid.RowDefinitions>
                                        <StackPanel Grid.Row="0">
                                            <TextBlock Text="🎮  Gaming Mode" FontSize="14.5" FontWeight="Bold" Foreground="#F8FAFC"/>
                                            <TextBlock Text="Save Kali RAM + Stop Hermes" FontSize="11.5" Foreground="#CBD5E1" TextWrapping="Wrap" Margin="0,4,0,0"/>
                                        </StackPanel>
                                        <Button x:Name="BtnGaming" Grid.Row="2" Style="{StaticResource ModeBtn}" Content="▶  Activate" Background="#DC2626" Margin="0,12,0,0"/>
                                    </Grid>
                                </Border>

                                <Border Grid.Column="2" CornerRadius="12" Background="#0D1E3A" BorderBrush="#1D4ED8" BorderThickness="1.2" Padding="14,12">
                                    <Grid>
                                        <Grid.RowDefinitions>
                                            <RowDefinition Height="Auto"/>
                                            <RowDefinition Height="*"/>
                                            <RowDefinition Height="Auto"/>
                                        </Grid.RowDefinitions>
                                        <StackPanel Grid.Row="0">
                                            <TextBlock Text="💼  Productivity Mode" FontSize="14.5" FontWeight="Bold" Foreground="#F8FAFC"/>
                                            <TextBlock Text="Start OmniRoute + Hermes + Kali &amp; checks" FontSize="11.5" Foreground="#CBD5E1" TextWrapping="Wrap" Margin="0,4,0,0"/>
                                        </StackPanel>
                                        <Button x:Name="BtnProd" Grid.Row="2" Style="{StaticResource ModeBtn}" Content="▶  Activate" Background="#2563EB" Margin="0,12,0,0"/>
                                    </Grid>
                                </Border>
                            </Grid>
                        </Grid>
                    </Border>

                    <Border Grid.Column="2" CornerRadius="14" Background="#0C172D" BorderBrush="#1E3A68" BorderThickness="1" Padding="16,14">
                        <Grid>
                            <Grid.RowDefinitions>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="*"/>
                                <RowDefinition Height="Auto"/>
                            </Grid.RowDefinitions>

                            <StackPanel Grid.Row="0">
                                <TextBlock Text="🤖  JARVIS Control" FontSize="15" FontWeight="Bold" Foreground="#F8FAFC"/>
                                <TextBlock Text="AI Assistant Service" FontSize="12" Foreground="#94A3B8"/>
                            </StackPanel>

                            <Border Grid.Row="1" CornerRadius="10" Background="#112240" BorderBrush="#1E3A68" BorderThickness="1" Padding="12,9" Margin="0,10,0,10">
                                <StackPanel>
                                    <TextBlock x:Name="TxtJarvisState" Text="JARVIS is OFF" FontSize="14" FontWeight="Bold" Foreground="#F8FAFC"/>
                                    <TextBlock x:Name="TxtJarvisSub" Text="Ready to start" FontSize="11.5" Foreground="#94A3B8" Margin="0,2,0,0"/>
                                </StackPanel>
                            </Border>

                            <TextBlock Grid.Row="2" Text="JARVIS Mode:" FontSize="12" FontWeight="SemiBold" Foreground="#CBD5E1" VerticalAlignment="Bottom" Margin="0,0,0,6"/>

                            <ComboBox x:Name="CmbJarvis" Grid.Row="3" Style="{StaticResource DarkComboBox}" Height="34">
                                <ComboBoxItem Content="OFF — Turn OFF" IsSelected="True"/>
                                <ComboBoxItem Content="ON  — Turn ON"/>
                            </ComboBox>
                        </Grid>
                    </Border>
                </Grid>

                <Border Grid.Row="3" CornerRadius="14" Background="#0C172D" BorderBrush="#1E3A68" BorderThickness="1" Padding="14,12">
                    <Grid>
                        <Grid.RowDefinitions>
                            <RowDefinition Height="Auto"/>
                            <RowDefinition Height="*"/>
                        </Grid.RowDefinitions>

                        <Grid Grid.Row="0" Margin="0,0,0,8">
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="Auto"/>
                            </Grid.ColumnDefinitions>
                            <StackPanel Grid.Column="0">
                                <TextBlock Text="☰  Activity Console" FontSize="14" FontWeight="Bold" Foreground="#F8FAFC"/>
                                <TextBlock Text="Live logs and system events" FontSize="11.5" Foreground="#94A3B8"/>
                            </StackPanel>
                            <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
                                <Button x:Name="BtnRefresh" Style="{StaticResource SmallActionBtn}" Content="↻  Refresh" Margin="0,0,8,0"/>
                                <Button x:Name="BtnClear"   Style="{StaticResource SmallActionBtn}" Content="🗑  Clear"/>
                            </StackPanel>
                        </Grid>

                        <Border Grid.Row="1" CornerRadius="10" Background="#070E1C" BorderBrush="#16294A" BorderThickness="1" Padding="10,8">
                            <RichTextBox x:Name="LogBox" IsReadOnly="True" Background="Transparent" BorderThickness="0"
                                         Foreground="#4ADE80" FontFamily="Cascadia Mono, Consolas" FontSize="12.5"
                                         VerticalScrollBarVisibility="Auto">
                                <RichTextBox.Resources>
                                    <Style TargetType="{x:Type Paragraph}">
                                        <Setter Property="Margin" Value="0,0,0,2"/>
                                    </Style>
                                </RichTextBox.Resources>
                            </RichTextBox>
                        </Border>
                    </Grid>
                </Border>
            </Grid>

            <Grid x:Name="ViewSettings" Grid.Row="0" Visibility="Collapsed"/>
            <Grid x:Name="ViewAbout" Grid.Row="0" Visibility="Collapsed"/>

            <Border Grid.Row="1" Margin="0,8,0,0" Padding="4,2">
                <TextBlock Text="🛡  Lab System  |  Secure • Optimized • Under Control" FontSize="11.5" Foreground="#64748B"/>
            </Border>
        </Grid>
    </Grid>
</Window>
"@

$reader = New-Object System.Xml.XmlNodeReader $xaml
$win = [Windows.Markup.XamlReader]::Load($reader)

$script:VmName     = "Kali Linux"
$script:VBoxExe    = "C:\Program Files\Oracle\VirtualBox\VBoxManage.exe"
if (-not (Test-Path $script:VBoxExe)) { $script:VBoxExe = "VBoxManage" }
$script:OmniUrl    = "http://localhost:20128"
$script:KaliTarget = "kali"
$script:McTarget   = "mc-server"
$script:Busy       = $false
$script:suppressJarvis = $false

$btnNavDash = $win.FindName("BtnNavDashboard")
$btnNavSett = $win.FindName("BtnNavSettings")
$btnNavAbt  = $win.FindName("BtnNavAbout")

$viewDash = $win.FindName("ViewDashboard")
$viewSett = $win.FindName("ViewSettings")
$viewAbt  = $win.FindName("ViewAbout")

$txtOmni      = $win.FindName("TxtOmniStatus")
$txtOmniSub   = $win.FindName("TxtOmniSub")
$txtKali      = $win.FindName("TxtKaliStatus")
$txtKaliSub   = $win.FindName("TxtKaliSub")
$txtHermes    = $win.FindName("TxtHermesStatus")
$txtHermesSub = $win.FindName("TxtHermesSub")

$txtJarvisState = $win.FindName("TxtJarvisState")
$txtJarvisSub   = $win.FindName("TxtJarvisSub")
$cmbJarvis      = $win.FindName("CmbJarvis")

$btnGaming  = $win.FindName("BtnGaming")
$btnProd    = $win.FindName("BtnProd")
$btnRefresh = $win.FindName("BtnRefresh")
$btnClear   = $win.FindName("BtnClear")
$logBox     = $win.FindName("LogBox")

$brushActive = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#1D4ED8")
$brushIdle   = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#94A3B8")
$brushWhite  = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#FFFFFF")
$brushGreen  = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#4ADE80")
$brushRed    = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#F87171")
$brushYellow = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#FACC15")
$brushCyan   = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#38BDF8")

function Set-Nav([string]$tab) {
    $btnNavDash.Background = [System.Windows.Media.Brushes]::Transparent
    $btnNavSett.Background = [System.Windows.Media.Brushes]::Transparent
    $btnNavAbt.Background  = [System.Windows.Media.Brushes]::Transparent
    $btnNavDash.Foreground = $brushIdle
    $btnNavSett.Foreground = $brushIdle
    $btnNavAbt.Foreground  = $brushIdle

    $viewDash.Visibility = "Collapsed"
    $viewSett.Visibility = "Collapsed"
    $viewAbt.Visibility  = "Collapsed"

    switch ($tab) {
        "Settings" {
            $btnNavSett.Background = $brushActive
            $btnNavSett.Foreground = $brushWhite
            $viewSett.Visibility = "Visible"
        }
        "About" {
            $btnNavAbt.Background = $brushActive
            $btnNavAbt.Foreground = $brushWhite
            $viewAbt.Visibility = "Visible"
        }
        default {
            $btnNavDash.Background = $brushActive
            $btnNavDash.Foreground = $brushWhite
            $viewDash.Visibility = "Visible"
        }
    }
}

$btnNavDash.Add_Click({ Set-Nav "Dashboard" })
$btnNavSett.Add_Click({ Set-Nav "Settings" })
$btnNavAbt.Add_Click({ Set-Nav "About" })

function Ui-Log([string]$msg, [string]$level = "INFO") {
    $win.Dispatcher.Invoke([Action]{
        $ts = (Get-Date).ToString("HH:mm:ss")
        $para = New-Object System.Windows.Documents.Paragraph
        $rTs = New-Object System.Windows.Documents.Run("[$ts] ")
        $rTs.Foreground = $brushIdle

        $rLvl = New-Object System.Windows.Documents.Run("$level  ")
        $rLvl.FontWeight = "Bold"
        $rLvl.Foreground = switch ($level) {
            "WARN" { $brushYellow }
            "ERR"  { $brushRed }
            "OK"   { $brushGreen }
            default { $brushCyan }
        }

        $rMsg = New-Object System.Windows.Documents.Run($msg)
        $rMsg.Foreground = $brushWhite

        [void]$para.Inlines.Add($rTs)
        [void]$para.Inlines.Add($rLvl)
        [void]$para.Inlines.Add($rMsg)
        [void]$logBox.Document.Blocks.Add($para)
        $logBox.ScrollToEnd()
    })
}

function Set-ControlsEnabled([bool]$enabled) {
    $win.Dispatcher.Invoke([Action]{
        $btnGaming.IsEnabled  = $enabled
        $btnProd.IsEnabled    = $enabled
        $btnRefresh.IsEnabled = $enabled
        $cmbJarvis.IsEnabled  = $enabled
    })
}

function Start-BackgroundAction([scriptblock]$workerBlock) {
    if ($script:Busy) {
        Ui-Log "An action is already running..." "WARN"
        return
    }
    $script:Busy = $true
    Set-ControlsEnabled $false

    $rs = [runspacefactory]::CreateRunspace()
    $rs.ApartmentState = "STA"
    $rs.ThreadOptions = "ReuseThread"
    $rs.Open()

    $rs.SessionStateProxy.SetVariable("win", $win)
    $rs.SessionStateProxy.SetVariable("VmName", $script:VmName)
    $rs.SessionStateProxy.SetVariable("VBoxExe", $script:VBoxExe)
    $rs.SessionStateProxy.SetVariable("OmniUrl", $script:OmniUrl)
    $rs.SessionStateProxy.SetVariable("KaliTarget", $script:KaliTarget)
    $rs.SessionStateProxy.SetVariable("McTarget", $script:McTarget)
    $rs.SessionStateProxy.SetVariable("txtOmni", $txtOmni)
    $rs.SessionStateProxy.SetVariable("txtOmniSub", $txtOmniSub)
    $rs.SessionStateProxy.SetVariable("txtKali", $txtKali)
    $rs.SessionStateProxy.SetVariable("txtKaliSub", $txtKaliSub)
    $rs.SessionStateProxy.SetVariable("txtHermes", $txtHermes)
    $rs.SessionStateProxy.SetVariable("txtHermesSub", $txtHermesSub)
    $rs.SessionStateProxy.SetVariable("txtJarvisState", $txtJarvisState)
    $rs.SessionStateProxy.SetVariable("txtJarvisSub", $txtJarvisSub)
    $rs.SessionStateProxy.SetVariable("cmbJarvis", $cmbJarvis)
    $rs.SessionStateProxy.SetVariable("logBox", $logBox)
    $rs.SessionStateProxy.SetVariable("btnGaming", $btnGaming)
    $rs.SessionStateProxy.SetVariable("btnProd", $btnProd)
    $rs.SessionStateProxy.SetVariable("btnRefresh", $btnRefresh)
    $rs.SessionStateProxy.SetVariable("brushIdle", $brushIdle)
    $rs.SessionStateProxy.SetVariable("brushWhite", $brushWhite)
    $rs.SessionStateProxy.SetVariable("brushGreen", $brushGreen)
    $rs.SessionStateProxy.SetVariable("brushRed", $brushRed)
    $rs.SessionStateProxy.SetVariable("brushYellow", $brushYellow)
    $rs.SessionStateProxy.SetVariable("brushCyan", $brushCyan)

    $ps = [powershell]::Create()
    $ps.Runspace = $rs
    [void]$ps.AddScript($workerBlock)

    $async = $ps.BeginInvoke()
    $timer = New-Object System.Windows.Threading.DispatcherTimer
    $timer.Interval = [TimeSpan]::FromMilliseconds(150)
    $timer.Add_Tick({
        if ($async.IsCompleted) {
            $timer.Stop()
            try { [void]$ps.EndInvoke($async) } catch {
                $msg = $_.Exception.Message
                $win.Dispatcher.Invoke([Action]{
                    $para = New-Object System.Windows.Documents.Paragraph
                    $r = New-Object System.Windows.Documents.Run("ERR  $msg")
                    $r.Foreground = $brushRed
                    [void]$para.Inlines.Add($r)
                    [void]$logBox.Document.Blocks.Add($para)
                    $logBox.ScrollToEnd()
                })
            }
            $ps.Dispose()
            $rs.Close()
            $rs.Dispose()
            $script:Busy = $false
            Set-ControlsEnabled $true
        }
    })
    $timer.Start()
}

$commonHelpers = {
    function BG-Log([string]$msg, [string]$level = "INFO") {
        $win.Dispatcher.Invoke([Action]{
            $ts = (Get-Date).ToString("HH:mm:ss")
            $para = New-Object System.Windows.Documents.Paragraph
            $rTs = New-Object System.Windows.Documents.Run("[$ts] ")
            $rTs.Foreground = $brushIdle
            $rLvl = New-Object System.Windows.Documents.Run("$level  ")
            $rLvl.FontWeight = "Bold"
            $rLvl.Foreground = switch ($level) {
                "WARN" { $brushYellow }
                "ERR"  { $brushRed }
                "OK"   { $brushGreen }
                default { $brushCyan }
            }
            $rMsg = New-Object System.Windows.Documents.Run($msg)
            $rMsg.Foreground = $brushWhite
            [void]$para.Inlines.Add($rTs)
            [void]$para.Inlines.Add($rLvl)
            [void]$para.Inlines.Add($rMsg)
            [void]$logBox.Document.Blocks.Add($para)
            $logBox.ScrollToEnd()
        })
    }

    function BG-TestPort([int]$port) {
        try {
            $c = New-Object System.Net.Sockets.TcpClient
            $ar = $c.BeginConnect("127.0.0.1", $port, $null, $null)
            $ok = $ar.AsyncWaitHandle.WaitOne(150, $false)
            if ($ok) { $c.EndConnect($ar) }
            $c.Close()
            return $ok
        } catch { return $false }
    }

    function BG-RefreshStatus {
        $omniUp = BG-TestPort 20128
        $running = & $VBoxExe list runningvms 2>$null
        $vmUp = $running -match [regex]::Escape("`"$VmName`"")
        $gwRaw = hermes gateway status 2>$null | Out-String
        $gwUp = $gwRaw -match "Gateway process running"

        $win.Dispatcher.Invoke([Action]{
            if ($omniUp) {
                $txtOmni.Text = "● Online"; $txtOmni.Foreground = $brushGreen; $txtOmniSub.Text = "Ready for use • Port 20128"
            } else {
                $txtOmni.Text = "● Offline"; $txtOmni.Foreground = $brushRed; $txtOmniSub.Text = "Service not running"
            }
            if ($vmUp) {
                $txtKali.Text = "● Running"; $txtKali.Foreground = $brushGreen; $txtKaliSub.Text = "IP: 192.168.0.113"
            } else {
                $txtKali.Text = "● Saved"; $txtKali.Foreground = $brushRed; $txtKaliSub.Text = "VM state saved to disk"
            }
            if ($gwUp) {
                $txtHermes.Text = "● Active"; $txtHermes.Foreground = $brushGreen; $txtHermesSub.Text = "Gateway process running"
            } else {
                $txtHermes.Text = "● Stopped"; $txtHermes.Foreground = $brushRed; $txtHermesSub.Text = "Service not running"
            }
            if ($omniUp -and $gwUp) {
                $cmbJarvis.SelectedIndex = 1; $txtJarvisState.Text = "JARVIS is ON"; $txtJarvisSub.Text = "Orchestration active"
            } else {
                $cmbJarvis.SelectedIndex = 0; $txtJarvisState.Text = "JARVIS is OFF"; $txtJarvisSub.Text = "Ready to start"
            }
        })
    }

    function BG-StartOmni {
        if (BG-TestPort 20128) {
            BG-Log "OmniRoute already online on port 20128." "OK"
            return $true
        }
        BG-Log "Starting OmniRoute server..." "INFO"
        $cmd = Get-Command "omniroute.cmd","omniroute" -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd) {
            Start-Process -FilePath $cmd.Source -WindowStyle Hidden
            for ($i = 0; $i -lt 10; $i++) {
                Start-Sleep -Milliseconds 400
                if (BG-TestPort 20128) {
                    BG-Log "OmniRoute online at $OmniUrl" "OK"
                    return $true
                }
            }
        }
        BG-Log "OmniRoute did not respond on port 20128." "WARN"
        return $false
    }

    function BG-StopOmni {
        if (-not (BG-TestPort 20128)) {
            BG-Log "OmniRoute already stopped." "INFO"
            return
        }
        BG-Log "Stopping OmniRoute on port 20128..." "INFO"
        $conns = Get-NetTCPConnection -LocalPort 20128 -ErrorAction SilentlyContinue
        if ($conns) {
            $conns.OwningProcess | Sort-Object -Unique | ForEach-Object {
                Stop-Process -Id $_ -Force -ErrorAction SilentlyContinue
            }
        }
        Start-Sleep -Milliseconds 300
        BG-Log "OmniRoute stopped." "OK"
    }

    function BG-Checks {
        BG-Log "Checking SSH nodes ($KaliTarget & $McTarget)..." "INFO"
        $mcOut = ssh -o BatchMode=yes -o ConnectTimeout=2 $McTarget "hostname" 2>$null
        if ($mcOut -eq "mc-server") { BG-Log "mc-server (192.168.0.101): READY" "OK" }
        else { BG-Log "mc-server (192.168.0.101): UNREACHABLE" "WARN" }

        $kaliOut = ssh -o BatchMode=yes -o ConnectTimeout=2 $KaliTarget "hostname" 2>$null
        if ($kaliOut) { BG-Log "Kali VM ($KaliTarget): READY" "OK" }
        else { BG-Log "Kali VM ($KaliTarget): BOOTING / CHECK SSH" "WARN" }
    }
}

$btnGaming.Add_Click({
    $sb = [scriptblock]::Create($commonHelpers.ToString() + @'
        BG-Log "Activating Gaming Mode..." "WARN"
        $running = & $VBoxExe list runningvms 2>$null
        if ($running -match [regex]::Escape("`"$VmName`"")) {
            BG-Log "Saving '$VmName' RAM state..." "INFO"
            & $VBoxExe controlvm "$VmName" savestate | Out-Null
        }
        hermes gateway stop | Out-Null
        BG-Log "Hermes stopped & Kali RAM freed." "OK"
        BG-RefreshStatus
'@)
    Start-BackgroundAction $sb
})

$btnProd.Add_Click({
    $sb = [scriptblock]::Create($commonHelpers.ToString() + @'
        BG-Log "Activating Productivity Mode..." "INFO"
        [void](BG-StartOmni)
        hermes gateway start | Out-Null
        $running = & $VBoxExe list runningvms 2>$null
        if ($running -notmatch [regex]::Escape("`"$VmName`"")) {
            BG-Log "Starting '$VmName' headless..." "INFO"
            & $VBoxExe startvm "$VmName" --type headless | Out-Null
        }
        BG-Checks
        BG-RefreshStatus
        BG-Log "Productivity Mode ready." "OK"
'@)
    Start-BackgroundAction $sb
})

$cmbJarvis.Add_SelectionChanged({
    if ($script:suppressJarvis -or $script:Busy) { return }
    $turnOn = ($cmbJarvis.SelectedIndex -eq 1)
    if ($turnOn) {
        $sb = [scriptblock]::Create($commonHelpers.ToString() + @'
            BG-Log "Turning JARVIS ON..." "INFO"
            $omniOk = BG-StartOmni
            hermes gateway start | Out-Null
            $running = & $VBoxExe list runningvms 2>$null
            if ($running -notmatch [regex]::Escape("`"$VmName`"")) {
                & $VBoxExe startvm "$VmName" --type headless | Out-Null
            }
            BG-Checks
            BG-RefreshStatus
            if ($omniOk) {
                BG-Log "Opening OmniRoute Dashboard..." "INFO"
                Start-Process "$OmniUrl/home"
            }
            BG-Log "JARVIS is ON." "OK"
'@)
    } else {
        $sb = [scriptblock]::Create($commonHelpers.ToString() + @'
            BG-Log "Turning JARVIS OFF..." "WARN"
            BG-StopOmni
            hermes gateway stop | Out-Null
            BG-RefreshStatus
            BG-Log "JARVIS is OFF." "OK"
'@)
    }
    Start-BackgroundAction $sb
})

$btnRefresh.Add_Click({
    $sb = [scriptblock]::Create($commonHelpers.ToString() + @'
        BG-Log "Checking service status..." "INFO"
        BG-RefreshStatus
        BG-Log "Status refreshed." "OK"
'@)
    Start-BackgroundAction $sb
})

$btnClear.Add_Click({
    $logBox.Document.Blocks.Clear()
    Ui-Log "Console cleared." "INFO"
})

$win.Add_ContentRendered({
    Ui-Log "Application started successfully." "OK"
    $sb = [scriptblock]::Create($commonHelpers.ToString() + @'
        BG-Log "Checking service status..." "INFO"
        BG-RefreshStatus
        BG-Log "Ready. Use the buttons or the JARVIS ON/OFF selector." "INFO"
'@)
    Start-BackgroundAction $sb
})

[void]$win.ShowDialog()
'@

Set-Content -Path "C:\Tools\LabControl.ps1" -Value $code -Encoding UTF8 -Force
Get-Process -Name "*LabControl*" -ErrorAction SilentlyContinue | Stop-Process -Force
Invoke-ps2exe -inputFile "C:\Tools\LabControl.ps1" -outputFile "C:\Tools\LabControl.exe" -noConsole -title "Doney Lab Control"
Start-Process "C:\Tools\LabControl.exe"