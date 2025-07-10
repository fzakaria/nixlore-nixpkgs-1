From: "Chirunos" <Chirunos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: text missing in graphical windows
Date: Thu, 10 Jul 2025 02:43:17 +0000
Message-ID: <423694.c3055132200@nixpkgs.nixlore.dev>
In-Reply-To: <423694@nixpkgs.nixlore.dev>
References: <423694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423694#issuecomment-3055132200
X-GitHub-Login: Chirunos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try bottles `51.21`? It has been in both unstable and stable for a while now.
The same happens, this is the output:
```
02:29:07 (INFO) Launching with URI: None 
02:29:07 (INFO) [Activate] request received. 

(bottles:73652): Gtk-WARNING **: 02:29:07.712: GtkLabel 0x29ed5570 reported baselines of minimum 684777 and natural 684777, but sizes of minimum -763703 and natural -763703. Baselines must be inside the widget size.
02:29:07 (WARNING) Bottles is only supported within a sandboxed format. Official sources of Bottles are available at: 
02:29:07 (WARNING) https://usebottles.com/download/ 
02:29:07 (WARNING) Please report any issues at: https://github.com/NixOS/nixpkgs/issues 
02:29:07 (INFO) Bottles Started! 

(bottles:73652): Gtk-WARNING **: 02:29:07.746: GtkImage 0x29e02170 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:07.746: GtkImage 0x29dfe960 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:07.746: GtkImage 0x29ebf050 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:07.746: GtkImage 0x29d8a110 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:07.746: GtkImage 0x29ebfa10 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:07.746: GtkImage 0x29f04f80 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 128 and natural 128. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:07.783: Widget reports min height of 44 for width of 832, but overall min height of 687048

(bottles:73652): Gtk-WARNING **: 02:29:07.784: Widget reports min height of 15 for width of 880, but overall min height of 687048

(bottles:73652): Gtk-WARNING **: 02:29:07.784: Widget reports min height of 2059172 for width of 880, but overall min height of 2061862

(bottles:73652): Gtk-WARNING **: 02:29:07.784: Widget reports min height of 2059172 for width of 880, but overall min height of 2061862

(bottles:73652): Gtk-WARNING **: 02:29:07.784: Widget reports min height of 24 for width of 324, but overall min height of 687048

(bottles:73652): Gtk-WARNING **: 02:29:07.784: Widget reports min height of 15 for width of 372, but overall min height of 687048

(bottles:73652): Gtk-WARNING **: 02:29:07.784: GtkLabel 0x29ed5570 reported baselines of minimum 687580 and natural 687580, but sizes of minimum -756605 and natural -756605. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:07.784: Widget reports min height of 0 for width of 372, but overall min height of 1374763

(bottles:73652): Gtk-WARNING **: 02:29:07.784: Widget reports min height of 66 for width of 372, but overall min height of 2061862

(bottles:73652): Gtk-WARNING **: 02:29:07.784: Widget reports min height of 66 for width of 372, but overall min height of 2061862
02:29:08 (ERROR) Data file not found. Creating new one. 
02:29:11 (INFO) Performing Bottles checks… 
02:29:11 (INFO) Runners path doesn't exist, creating now. 
02:29:11 (INFO) Runtimes path doesn't exist, creating now. 
02:29:11 (INFO) WineBridge path doesn't exist, creating now. 
02:29:11 (INFO) Bottles path doesn't exist, creating now. 
02:29:11 (INFO) Dxvk path doesn't exist, creating now. 
02:29:11 (INFO) Vkd3d path doesn't exist, creating now. 
02:29:11 (INFO) Nvapi path doesn't exist, creating now. 
02:29:11 (INFO) Templates path doesn't exist, creating now. 
02:29:11 (INFO) Temp path doesn't exist, creating now. 
02:29:11 (INFO) LatencyFleX path doesn't exist, creating now. 
02:29:11 (INFO) Runners found:
	 - sys-wine-10.7
 

(bottles:73652): Gtk-WARNING **: 02:29:11.214: GtkImage 0x2a0838e0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.214: GtkImage 0x29fd6250 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 320 and natural 320. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.214: GtkImage 0x2a0587a0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 128 and natural 128. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.215: AdwClamp 0x2a044830 (clamp) reported min height 100 and natural height 80 in measure() with for_size=-1; natural size must be >= min size

(bottles:73652): Gtk-WARNING **: 02:29:11.215: AdwClamp 0x2a06e5d0 (clamp) reported min height 688526 and natural height 681861 in measure() with for_size=-1; natural size must be >= min size
02:29:11 (WARNING) Library file not found, creating new one 
02:29:11 (INFO) Library saved 

(bottles:73652): Gtk-WARNING **: 02:29:11.264: GtkImage 0x29df2ed0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.264: GtkImage 0x2a6d14a0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.264: GtkImage 0x2a6f7150 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.264: GtkImage 0x2a6dac20 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.264: GtkImage 0x2a709090 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.264: GtkImage 0x29e006f0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.264: GtkImage 0x2a68d690 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 128 and natural 128. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a0947b0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a0d8ca0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a0dc520 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a6b2120 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a6b4050 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a6b8010 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a65a3d0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a65e070 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a65fbb0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x29ff0be0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a6ba920 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a6bc880 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkImage 0x2a66f3b0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 128 and natural 128. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: AdwClamp 0x2a6903b0 (clamp) reported min height 695837 and natural height 234 in measure() with for_size=-1; natural size must be >= min size

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkLabel 0x2a671130 reported baselines of minimum 695605 and natural 695605, but sizes of minimum -717051 and natural -717051. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: Widget reports min height of 200 for width of 216, but overall min height of 2081559

(bottles:73652): Gtk-WARNING **: 02:29:11.265: Widget reports min height of 272 for width of 240, but overall min height of 2081631

(bottles:73652): Gtk-WARNING **: 02:29:11.265: Widget reports min height of 272 for width of 240, but overall min height of 2081631

(bottles:73652): Gtk-WARNING **: 02:29:11.265: GtkLabel 0x2a671130 reported baselines of minimum 695584 and natural 695584, but sizes of minimum 675038 and natural 675038. Baselines must be inside the widget size.

(bottles:73652): Gtk-WARNING **: 02:29:11.265: Widget reports min height of 937396 for width of 128, but overall min height of 2081559

(bottles:73652): Gtk-WARNING **: 02:29:11.265: Widget reports min height of 937468 for width of 152, but overall min height of 2081631

(bottles:73652): Gtk-WARNING **: 02:29:11.265: Widget reports min height of 937468 for width of 152, but overall min height of 2081631

(bottles:73652): Gtk-WARNING **: 02:29:11.270: GtkImage 0x2a07d730 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.
02:29:11 (INFO) Catalog installers loaded 
02:29:12 (INFO) Catalog dependencies loaded 
02:29:12 (INFO) Catalog components loaded
```
