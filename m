From: "jcleng" <jcleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.05 X11 not support?
Date: Sat, 07 Sep 2024 15:53:44 +0000
Message-ID: <340305.c2335654217@nixpkgs.nixlore.dev>
In-Reply-To: <340305@nixpkgs.nixlore.dev>
References: <340305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340305#issuecomment-2335654217
X-GitHub-Login: jcleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900
```
nixos sddm[1356]: Initializing...
8月 30 19:23:14 nixos sddm[1356]: Starting...
8月 30 19:23:14 nixos sddm[1356]: Logind interface found
8月 30 19:23:14 nixos sddm[1356]: Adding new display...
8月 30 19:23:14 nixos sddm[1356]: Loaded empty theme configuration
8月 30 19:23:14 nixos sddm[1356]: Xauthority path: "/run/sddm/xauth_yyXFJf"
8月 30 19:23:14 nixos sddm[1356]: Using VT 2
8月 30 19:23:14 nixos sddm[1356]: Display server starting...
8月 30 19:23:14 nixos sddm[1356]: Writing cookie to "/run/sddm/xauth_yyXFJf"
8月 30 19:23:14 nixos sddm[1356]: Running: /nix/store/90ih9sbk43f5zi7ayq0w5dqy615zjnc9-xserver-wrapper -dpi 192 -background none -seat seat0 vt2 -auth /run/sddm/xauth_yyXFJf -noreset -displayfd 16
8月 30 19:23:14 nixos xserver-wrapper[1421]: X.Org X Server 1.21.1.13
8月 30 19:23:14 nixos xserver-wrapper[1421]: X Protocol Version 11, Revision 0
8月 30 19:23:14 nixos xserver-wrapper[1421]: Current Operating System: Linux nixos 6.10.0 #1-NixOS SMP PREEMPT_DYNAMIC Sun Jul 14 22:43:32 UTC 2024 x86_64
8月 30 19:23:14 nixos xserver-wrapper[1421]: Kernel command line: initrd=\EFI\nixos\qahb33vcq1r25jdk7axxwm0ia3n32lxy-initrd-linux-6.10-initrd.efi init=/nix/store/768ck6g7dp8ldcldkzm3k661drk95nji-nixos-system-nixos-24.05.2933.c716603a63ac/init i915.force_probe=46a6 loglevel=4
8月 30 19:23:14 nixos xserver-wrapper[1421]:
8月 30 19:23:14 nixos xserver-wrapper[1421]: Current version of pixman: 0.43.4
8月 30 19:23:14 nixos xserver-wrapper[1421]:         Before reporting problems, check http://wiki.x.org
8月 30 19:23:14 nixos xserver-wrapper[1421]:         to make sure that you have the latest version.
8月 30 19:23:14 nixos xserver-wrapper[1421]: Markers: (--) probed, (**) from config file, (==) default setting,
8月 30 19:23:14 nixos xserver-wrapper[1421]:         (++) from command line, (!!) notice, (II) informational,
8月 30 19:23:14 nixos xserver-wrapper[1421]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
8月 30 19:23:14 nixos xserver-wrapper[1421]: (++) Log file: "/dev/null", Time: Fri Aug 30 19:23:14 2024
8月 30 19:23:14 nixos xserver-wrapper[1421]: (++) Using config file: "/nix/store/qqf33b1z2j243hgsq2lh7dg7w25311gv-xserver.conf"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (==) Using config directory: "/etc/X11/xorg.conf.d"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (==) Using system config directory "/nix/store/n0l10h5fsnfcn4b7wqkskfq2cd0qah91-xorg-server-21.1.13/share/X11/xorg.conf.d"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (==) ServerLayout "Layout[all]"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (**) |-->Screen "Screen-amdgpu[0]" (0)
8月 30 19:23:14 nixos xserver-wrapper[1421]: (**) |   |-->Monitor "<default monitor>"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (**) |   |-->Device "Device-amdgpu[0]"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (==) No monitor specified for screen "Screen-amdgpu[0]".
8月 30 19:23:14 nixos xserver-wrapper[1421]:         Using a default monitor configuration.
8月 30 19:23:14 nixos xserver-wrapper[1421]: (**) Option "DontZap" "on"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (**) Option "AllowMouseOpenFail" "on"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (**) Allowing byte-swapped clients
8月 30 19:23:14 nixos xserver-wrapper[1421]: (==) Automatically adding devices
8月 30 19:23:14 nixos xserver-wrapper[1421]: (==) Automatically enabling devices
8月 30 19:23:14 nixos xserver-wrapper[1421]: (==) Automatically adding GPU devices
8月 30 19:23:14 nixos xserver-wrapper[1421]: (==) Automatically binding GPU devices
8月 30 19:23:14 nixos xserver-wrapper[1421]: (==) Max clients allowed: 256, resource mask: 0x1fffff
8月 30 19:23:14 nixos xserver-wrapper[1421]: (**) FontPath set to:
8月 30 19:23:14 nixos xserver-wrapper[1421]:         /nix/store/8hii3i23c153yfmq8jx5p26687v3rqad-font-cursor-misc-1.0.4/lib/X11/fonts/misc,
8月 30 19:23:14 nixos xserver-wrapper[1421]:         /nix/store/kidygc3b8vd7rkr5ldn5czh9220si0b6-font-misc-misc-1.1.3/lib/X11/fonts/misc,
8月 30 19:23:14 nixos xserver-wrapper[1421]:         /nix/store/8x05jacifr3z3ckyc44l7mws2y7xm6jj-unifont-15.1.05/share/fonts,
8月 30 19:23:14 nixos xserver-wrapper[1421]:         /nix/store/zhv4rvplhnvs5m41qgjabl6zznrwm74v-font-adobe-100dpi-1.0.4/lib/X11/fonts/100dpi,
8月 30 19:23:14 nixos xserver-wrapper[1421]:         /nix/store/jk8lfd9lx4qm4bvm4arv9cs4rsg8p90m-font-adobe-75dpi-1.0.4/lib/X11/fonts/75dpi,
8月 30 19:23:14 nixos xserver-wrapper[1421]:         /nix/store/p26plzibxwid3idjsj8226hm29kkwyqd-X11-fonts/share/X11/fonts
8月 30 19:23:14 nixos xserver-wrapper[1421]: (**) ModulePath set to "/nix/store/mclvvkjm3lcy8g1cda3s4i7sg4h198a0-xf86-video-amdgpu-23.0.0/lib/xorg/modules,/nix/store/n0l10h5fsnfcn4b7wqkskfq2cd0qah91-xorg-server-21.1.13/lib/xorg/modules,/nix/store/vplakkglsj49h63wdpdnxy029llv1xid-xf86-input-evdev-2.10.6/lib/xorg/modules,/nix/store/sl3k2q7xwnr5zh4cwfajjs9hyz9pdvpn-xf86-input-libinput-1.4.0/lib/xorg/modules"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) The server relies on udev to provide the list of input devices.
8月 30 19:23:14 nixos xserver-wrapper[1421]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) Loader magic: 0x640e40
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) Module ABI versions:
8月 30 19:23:14 nixos xserver-wrapper[1421]:         X.Org ANSI C Emulation: 0.4
8月 30 19:23:14 nixos xserver-wrapper[1421]:         X.Org Video Driver: 25.2
8月 30 19:23:14 nixos xserver-wrapper[1421]:         X.Org XInput driver : 24.4
8月 30 19:23:14 nixos xserver-wrapper[1421]:         X.Org Server Extension : 10.0
8月 30 19:23:14 nixos xserver-wrapper[1421]: (++) using VT number 2
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) xfree86: Adding drm device (/dev/dri/card1)
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
8月 30 19:23:14 nixos xserver-wrapper[1421]: (--) PCI:*(0@0:2:0) 8086:46a6:17aa:3f96 rev 12, Mem @ 0x601c000000/16777216, 0x4000000000/268435456, I/O @ 0x00003000/64, BIOS @ 0x????????/131072
8月 30 19:23:14 nixos xserver-wrapper[1421]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) "glx" will be loaded by default.
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) LoadModule: "glx"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) Loading /nix/store/n0l10h5fsnfcn4b7wqkskfq2cd0qah91-xorg-server-21.1.13/lib/xorg/modules/extensions/libglx.so
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) Module glx: vendor="X.Org Foundation"
8月 30 19:23:14 nixos xserver-wrapper[1421]:         compiled for 1.21.1.13, module version = 1.0.0
8月 30 19:23:14 nixos xserver-wrapper[1421]:         ABI class: X.Org Server Extension, version 10.0
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) LoadModule: "amdgpu"
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) Loading /nix/store/mclvvkjm3lcy8g1cda3s4i7sg4h198a0-xf86-video-amdgpu-23.0.0/lib/xorg/modules/drivers/amdgpu_drv.so
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) Module amdgpu: vendor="X.Org Foundation"
8月 30 19:23:14 nixos xserver-wrapper[1421]:         compiled for 1.21.1.13, module version = 23.0.0
8月 30 19:23:14 nixos xserver-wrapper[1421]:         Module class: X.Org Video Driver
8月 30 19:23:14 nixos xserver-wrapper[1421]:         ABI class: X.Org Video Driver, version 25.2
8月 30 19:23:14 nixos xserver-wrapper[1421]: (II) AMDGPU: Driver for AMD Radeon:
8月 30 19:23:14 nixos xserver-wrapper[1421]:         All GPUs supported by the amdgpu kernel driver
8月 30 19:23:14 nixos xserver-wrapper[1421]: (EE) No devices detected.
8月 30 19:23:14 nixos xserver-wrapper[1421]: (EE)
8月 30 19:23:14 nixos xserver-wrapper[1421]: Fatal server error:
8月 30 19:23:14 nixos xserver-wrapper[1421]: (EE) no screens found(EE)
8月 30 19:23:14 nixos xserver-wrapper[1421]: (EE)
8月 30 19:23:14 nixos xserver-wrapper[1421]: Please consult the The X.Org Foundation support
8月 30 19:23:14 nixos xserver-wrapper[1421]:          at http://wiki.x.org
8月 30 19:23:14 nixos xserver-wrapper[1421]:  for help.
8月 30 19:23:14 nixos xserver-wrapper[1421]: (EE) Please also check the log file at "/dev/null" for additional information.
8月 30 19:23:14 nixos xserver-wrapper[1421]: (EE)
8月 30 19:23:14 nixos xserver-wrapper[1421]: (EE) Server terminated with error (1). Closing log file.
8月 30 19:23:14 nixos sddm[1356]: Failed to read display number from pipe
8月 30 19:23:14 nixos sddm[1356]: Display server stopping...
8月 30 19:23:14 nixos sddm[1356]: Attempt 1 starting the Display server on vt 2 failed
8月 30 19:23:15 nixos .libvirtd-wrapp[1333]: libvirt version: 10.0.0
8月 30 19:23:15 nixos .libvirtd-wrapp[1333]: hostname: nixos
8月 30 19:23:15 nixos .libvirtd-wrapp[1333]: error from service: GDBus.Error:org.freedesktop.DBus.Error.FileNotFound: No such file or directory
8月 30 19:23:15 nixos .libvirtd-wrapp[1333]: Failed to get host power management capabilities
8月 30 19:23:16 nixos sddm[1356]: Display server starting...
8月 30 19:23:16 nixos sddm[1356]: Writing cookie to "/run/sddm/xauth_yyXFJf"
8月 30 19:23:16 nixos sddm[1356]: Running: /nix/store/90ih9sbk43f5zi7ayq0w5dqy615zjnc9-xserver-wrapper -dpi 192 -background none -seat seat0 vt2 -auth /run/sddm/xauth_yyXFJf -noreset -displayfd 16
8月 30 19:23:16 nixos xserver-wrapper[1456]: X.Org X Server 1.21.1.13
8月 30 19:23:16 nixos xserver-wrapper[1456]: X Protocol Version 11, Revision 0
8月 30 19:23:16 nixos xserver-wrapper[1456]: Current Operating System: Linux nixos 6.10.0 #1-NixOS SMP PREEMPT_DYNAMIC Sun Jul 14 22:43:32 UTC 2024 x86_64
8月 30 19:23:16 nixos xserver-wrapper[1456]: Kernel command line: initrd=\EFI\nixos\qahb33vcq1r25jdk7axxwm0ia3n32lxy-initrd-linux-6.10-initrd.efi init=/nix/store/768ck6g7dp8ldcldkzm3k661drk95nji-nixos-system-nixos-24.05.2933.c716603a63ac/init i915.force_probe=46a6 loglevel=4
8月 30 19:23:16 nixos xserver-wrapper[1456]:
8月 30 19:23:16 nixos xserver-wrapper[1456]: Current version of pixman: 0.43.4
8月 30 19:23:16 nixos xserver-wrapper[1456]:         Before reporting problems, check http://wiki.x.org
8月 30 19:23:16 nixos xserver-wrapper[1456]:         to make sure that you have the latest version.
8月 30 19:23:16 nixos xserver-wrapper[1456]: Markers: (--) probed, (**) from config file, (==) default setting,
8月 30 19:23:16 nixos xserver-wrapper[1456]:         (++) from command line, (!!) notice, (II) informational,
8月 30 19:23:16 nixos xserver-wrapper[1456]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
8月 30 19:23:16 nixos xserver-wrapper[1456]: (++) Log file: "/dev/null", Time: Fri Aug 30 19:23:16 2024
8月 30 19:23:16 nixos xserver-wrapper[1456]: (++) Using config file: "/nix/store/qqf33b1z2j243hgsq2lh7dg7w25311gv-xserver.conf"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (==) Using config directory: "/etc/X11/xorg.conf.d"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (==) Using system config directory "/nix/store/n0l10h5fsnfcn4b7wqkskfq2cd0qah91-xorg-server-21.1.13/share/X11/xorg.conf.d"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (==) ServerLayout "Layout[all]"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (**) |-->Screen "Screen-amdgpu[0]" (0)
8月 30 19:23:16 nixos xserver-wrapper[1456]: (**) |   |-->Monitor "<default monitor>"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (**) |   |-->Device "Device-amdgpu[0]"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (==) No monitor specified for screen "Screen-amdgpu[0]".
8月 30 19:23:16 nixos xserver-wrapper[1456]:         Using a default monitor configuration.
8月 30 19:23:16 nixos xserver-wrapper[1456]: (**) Option "DontZap" "on"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (**) Option "AllowMouseOpenFail" "on"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (**) Allowing byte-swapped clients
8月 30 19:23:16 nixos xserver-wrapper[1456]: (==) Automatically adding devices
8月 30 19:23:16 nixos xserver-wrapper[1456]: (==) Automatically enabling devices
8月 30 19:23:16 nixos xserver-wrapper[1456]: (==) Automatically adding GPU devices
8月 30 19:23:16 nixos xserver-wrapper[1456]: (==) Automatically binding GPU devices
8月 30 19:23:16 nixos xserver-wrapper[1456]: (==) Max clients allowed: 256, resource mask: 0x1fffff
8月 30 19:23:16 nixos xserver-wrapper[1456]: (**) FontPath set to:
8月 30 19:23:16 nixos xserver-wrapper[1456]:         /nix/store/8hii3i23c153yfmq8jx5p26687v3rqad-font-cursor-misc-1.0.4/lib/X11/fonts/misc,
8月 30 19:23:16 nixos xserver-wrapper[1456]:         /nix/store/kidygc3b8vd7rkr5ldn5czh9220si0b6-font-misc-misc-1.1.3/lib/X11/fonts/misc,
8月 30 19:23:16 nixos xserver-wrapper[1456]:         /nix/store/8x05jacifr3z3ckyc44l7mws2y7xm6jj-unifont-15.1.05/share/fonts,
8月 30 19:23:16 nixos xserver-wrapper[1456]:         /nix/store/zhv4rvplhnvs5m41qgjabl6zznrwm74v-font-adobe-100dpi-1.0.4/lib/X11/fonts/100dpi,
8月 30 19:23:16 nixos xserver-wrapper[1456]:         /nix/store/jk8lfd9lx4qm4bvm4arv9cs4rsg8p90m-font-adobe-75dpi-1.0.4/lib/X11/fonts/75dpi,
8月 30 19:23:16 nixos xserver-wrapper[1456]:         /nix/store/p26plzibxwid3idjsj8226hm29kkwyqd-X11-fonts/share/X11/fonts
8月 30 19:23:16 nixos xserver-wrapper[1456]: (**) ModulePath set to "/nix/store/mclvvkjm3lcy8g1cda3s4i7sg4h198a0-xf86-video-amdgpu-23.0.0/lib/xorg/modules,/nix/store/n0l10h5fsnfcn4b7wqkskfq2cd0qah91-xorg-server-21.1.13/lib/xorg/modules,/nix/store/vplakkglsj49h63wdpdnxy029llv1xid-xf86-input-evdev-2.10.6/lib/xorg/modules,/nix/store/sl3k2q7xwnr5zh4cwfajjs9hyz9pdvpn-xf86-input-libinput-1.4.0/lib/xorg/modules"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) The server relies on udev to provide the list of input devices.
8月 30 19:23:16 nixos xserver-wrapper[1456]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) Loader magic: 0x640e40
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) Module ABI versions:
8月 30 19:23:16 nixos xserver-wrapper[1456]:         X.Org ANSI C Emulation: 0.4
8月 30 19:23:16 nixos xserver-wrapper[1456]:         X.Org Video Driver: 25.2
8月 30 19:23:16 nixos xserver-wrapper[1456]:         X.Org XInput driver : 24.4
8月 30 19:23:16 nixos xserver-wrapper[1456]:         X.Org Server Extension : 10.0
8月 30 19:23:16 nixos xserver-wrapper[1456]: (++) using VT number 2
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) xfree86: Adding drm device (/dev/dri/card1)
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
8月 30 19:23:16 nixos xserver-wrapper[1456]: (--) PCI:*(0@0:2:0) 8086:46a6:17aa:3f96 rev 12, Mem @ 0x601c000000/16777216, 0x4000000000/268435456, I/O @ 0x00003000/64, BIOS @ 0x????????/131072
8月 30 19:23:16 nixos xserver-wrapper[1456]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) "glx" will be loaded by default.
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) LoadModule: "glx"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) Loading /nix/store/n0l10h5fsnfcn4b7wqkskfq2cd0qah91-xorg-server-21.1.13/lib/xorg/modules/extensions/libglx.so
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) Module glx: vendor="X.Org Foundation"
8月 30 19:23:16 nixos xserver-wrapper[1456]:         compiled for 1.21.1.13, module version = 1.0.0
8月 30 19:23:16 nixos xserver-wrapper[1456]:         ABI class: X.Org Server Extension, version 10.0
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) LoadModule: "amdgpu"
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) Loading /nix/store/mclvvkjm3lcy8g1cda3s4i7sg4h198a0-xf86-video-amdgpu-23.0.0/lib/xorg/modules/drivers/amdgpu_drv.so
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) Module amdgpu: vendor="X.Org Foundation"
8月 30 19:23:16 nixos xserver-wrapper[1456]:         compiled for 1.21.1.13, module version = 23.0.0
8月 30 19:23:16 nixos xserver-wrapper[1456]:         Module class: X.Org Video Driver
8月 30 19:23:16 nixos xserver-wrapper[1456]:         ABI class: X.Org Video Driver, version 25.2
8月 30 19:23:16 nixos xserver-wrapper[1456]: (II) AMDGPU: Driver for AMD Radeon:
8月 30 19:23:16 nixos xserver-wrapper[1456]:         All GPUs supported by the amdgpu kernel driver
8月 30 19:23:16 nixos xserver-wrapper[1456]: (EE) No devices detected.
8月 30 19:23:16 nixos xserver-wrapper[1456]: (EE)
8月 30 19:23:16 nixos xserver-wrapper[1456]: Fatal server error:
8月 30 19:23:16 nixos xserver-wrapper[1456]: (EE) no screens found(EE)
8月 30 19:23:16 nixos xserver-wrapper[1456]: (EE)
8月 30 19:23:16 nixos xserver-wrapper[1456]: Please consult the The X.Org Foundation support
8月 30 19:23:16 nixos xserver-wrapper[1456]:          at http://wiki.x.org
8月 30 19:23:16 nixos xserver-wrapper[1456]:  for help.
8月 30 19:23:16 nixos xserver-wrapper[1456]: (EE) Please also check the log file at "/dev/null" for additional information.
8月 30 19:23:16 nixos xserver-wrapper[1456]: (EE)
8月 30 19:23:16 nixos xserver-wrapper[1456]: (EE) Server terminated with error (1). Closing log file.
8月 30 19:23:16 nixos sddm[1356]: Failed to read display number from pipe
8月 30 19:23:16 nixos sddm[1356]: Display server stopping...
8月 30 19:23:16 nixos sddm[1356]: Attempt 2 starting the Display server on vt 2 failed
8月 30 19:23:17 nixos systemd[1]: systemd-rfkill.service: Deactivated successfully.
8月 30 19:23:17 nixos wpa_supplicant[1325]: wlp0s20f3: CTRL-EVENT-REGDOM-CHANGE init=DRIVER type=COUNTRY alpha2=CN
8月 30 19:23:18 nixos sddm[1356]: Display server starting...
8月 30 19:23:18 nixos sddm[1356]: Writing cookie to "/run/sddm/xauth_yyXFJf"
8月 30 19:23:18 nixos sddm[1356]: Running: /nix/store/90ih9sbk43f5zi7ayq0w5dqy615zjnc9-xserver-wrapper -dpi 192 -background none -seat seat0 vt2 -auth /run/sddm/xauth_yyXFJf -noreset -displayfd 16
8月 30 19:23:18 nixos xserver-wrapper[1460]: X.Org X Server 1.21.1.13
8月 30 19:23:18 nixos xserver-wrapper[1460]: X Protocol Version 11, Revision 0
8月 30 19:23:18 nixos xserver-wrapper[1460]: Current Operating System: Linux nixos 6.10.0 #1-NixOS SMP PREEMPT_DYNAMIC Sun Jul 14 22:43:32 UTC 2024 x86_64
8月 30 19:23:18 nixos xserver-wrapper[1460]: Kernel command line: initrd=\EFI\nixos\qahb33vcq1r25jdk7axxwm0ia3n32lxy-initrd-linux-6.10-initrd.efi init=/nix/store/768ck6g7dp8ldcldkzm3k661drk95nji-nixos-system-nixos-24.05.2933.c716603a63ac/init i915.force_probe=46a6 loglevel=4
8月 30 19:23:18 nixos xserver-wrapper[1460]:
8月 30 19:23:18 nixos xserver-wrapper[1460]: Current version of pixman: 0.43.4
8月 30 19:23:18 nixos xserver-wrapper[1460]:         Before reporting problems, check http://wiki.x.org
8月 30 19:23:18 nixos xserver-wrapper[1460]:         to make sure that you have the latest version.
8月 30 19:23:18 nixos xserver-wrapper[1460]: Markers: (--) probed, (**) from config file, (==) default setting,
8月 30 19:23:18 nixos xserver-wrapper[1460]:         (++) from command line, (!!) notice, (II) informational,
8月 30 19:23:18 nixos xserver-wrapper[1460]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
8月 30 19:23:18 nixos xserver-wrapper[1460]: (++) Log file: "/dev/null", Time: Fri Aug 30 19:23:18 2024
8月 30 19:23:18 nixos xserver-wrapper[1460]: (++) Using config file: "/nix/store/qqf33b1z2j243hgsq2lh7dg7w25311gv-xserver.conf"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (==) Using config directory: "/etc/X11/xorg.conf.d"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (==) Using system config directory "/nix/store/n0l10h5fsnfcn4b7wqkskfq2cd0qah91-xorg-server-21.1.13/share/X11/xorg.conf.d"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (==) ServerLayout "Layout[all]"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (**) |-->Screen "Screen-amdgpu[0]" (0)
8月 30 19:23:18 nixos xserver-wrapper[1460]: (**) |   |-->Monitor "<default monitor>"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (**) |   |-->Device "Device-amdgpu[0]"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (==) No monitor specified for screen "Screen-amdgpu[0]".
8月 30 19:23:18 nixos xserver-wrapper[1460]:         Using a default monitor configuration.
8月 30 19:23:18 nixos xserver-wrapper[1460]: (**) Option "DontZap" "on"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (**) Option "AllowMouseOpenFail" "on"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (**) Allowing byte-swapped clients
8月 30 19:23:18 nixos xserver-wrapper[1460]: (==) Automatically adding devices
8月 30 19:23:18 nixos xserver-wrapper[1460]: (==) Automatically enabling devices
8月 30 19:23:18 nixos xserver-wrapper[1460]: (==) Automatically adding GPU devices
8月 30 19:23:18 nixos xserver-wrapper[1460]: (==) Automatically binding GPU devices
8月 30 19:23:18 nixos xserver-wrapper[1460]: (==) Max clients allowed: 256, resource mask: 0x1fffff
8月 30 19:23:18 nixos xserver-wrapper[1460]: (**) FontPath set to:
8月 30 19:23:18 nixos xserver-wrapper[1460]:         /nix/store/8hii3i23c153yfmq8jx5p26687v3rqad-font-cursor-misc-1.0.4/lib/X11/fonts/misc,
8月 30 19:23:18 nixos xserver-wrapper[1460]:         /nix/store/kidygc3b8vd7rkr5ldn5czh9220si0b6-font-misc-misc-1.1.3/lib/X11/fonts/misc,
8月 30 19:23:18 nixos xserver-wrapper[1460]:         /nix/store/8x05jacifr3z3ckyc44l7mws2y7xm6jj-unifont-15.1.05/share/fonts,
8月 30 19:23:18 nixos xserver-wrapper[1460]:         /nix/store/zhv4rvplhnvs5m41qgjabl6zznrwm74v-font-adobe-100dpi-1.0.4/lib/X11/fonts/100dpi,
8月 30 19:23:18 nixos xserver-wrapper[1460]:         /nix/store/jk8lfd9lx4qm4bvm4arv9cs4rsg8p90m-font-adobe-75dpi-1.0.4/lib/X11/fonts/75dpi,
8月 30 19:23:18 nixos xserver-wrapper[1460]:         /nix/store/p26plzibxwid3idjsj8226hm29kkwyqd-X11-fonts/share/X11/fonts
8月 30 19:23:18 nixos xserver-wrapper[1460]: (**) ModulePath set to "/nix/store/mclvvkjm3lcy8g1cda3s4i7sg4h198a0-xf86-video-amdgpu-23.0.0/lib/xorg/modules,/nix/store/n0l10h5fsnfcn4b7wqkskfq2cd0qah91-xorg-server-21.1.13/lib/xorg/modules,/nix/store/vplakkglsj49h63wdpdnxy029llv1xid-xf86-input-evdev-2.10.6/lib/xorg/modules,/nix/store/sl3k2q7xwnr5zh4cwfajjs9hyz9pdvpn-xf86-input-libinput-1.4.0/lib/xorg/modules"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) The server relies on udev to provide the list of input devices.
8月 30 19:23:18 nixos xserver-wrapper[1460]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) Loader magic: 0x640e40
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) Module ABI versions:
8月 30 19:23:18 nixos xserver-wrapper[1460]:         X.Org ANSI C Emulation: 0.4
8月 30 19:23:18 nixos xserver-wrapper[1460]:         X.Org Video Driver: 25.2
8月 30 19:23:18 nixos xserver-wrapper[1460]:         X.Org XInput driver : 24.4
8月 30 19:23:18 nixos xserver-wrapper[1460]:         X.Org Server Extension : 10.0
8月 30 19:23:18 nixos xserver-wrapper[1460]: (++) using VT number 2
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) xfree86: Adding drm device (/dev/dri/card1)
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card1
8月 30 19:23:18 nixos xserver-wrapper[1460]: (--) PCI:*(0@0:2:0) 8086:46a6:17aa:3f96 rev 12, Mem @ 0x601c000000/16777216, 0x4000000000/268435456, I/O @ 0x00003000/64, BIOS @ 0x????????/131072
8月 30 19:23:18 nixos xserver-wrapper[1460]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) "glx" will be loaded by default.
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) LoadModule: "glx"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) Loading /nix/store/n0l10h5fsnfcn4b7wqkskfq2cd0qah91-xorg-server-21.1.13/lib/xorg/modules/extensions/libglx.so
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) Module glx: vendor="X.Org Foundation"
8月 30 19:23:18 nixos xserver-wrapper[1460]:         compiled for 1.21.1.13, module version = 1.0.0
8月 30 19:23:18 nixos xserver-wrapper[1460]:         ABI class: X.Org Server Extension, version 10.0
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) LoadModule: "amdgpu"
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) Loading /nix/store/mclvvkjm3lcy8g1cda3s4i7sg4h198a0-xf86-video-amdgpu-23.0.0/lib/xorg/modules/drivers/amdgpu_drv.so
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) Module amdgpu: vendor="X.Org Foundation"
8月 30 19:23:18 nixos xserver-wrapper[1460]:         compiled for 1.21.1.13, module version = 23.0.0
8月 30 19:23:18 nixos xserver-wrapper[1460]:         Module class: X.Org Video Driver
8月 30 19:23:18 nixos xserver-wrapper[1460]:         ABI class: X.Org Video Driver, version 25.2
8月 30 19:23:18 nixos xserver-wrapper[1460]: (II) AMDGPU: Driver for AMD Radeon:
8月 30 19:23:18 nixos xserver-wrapper[1460]:         All GPUs supported by the amdgpu kernel driver
8月 30 19:23:18 nixos xserver-wrapper[1460]: (EE) No devices detected.
8月 30 19:23:18 nixos xserver-wrapper[1460]: (EE)
8月 30 19:23:18 nixos xserver-wrapper[1460]: Fatal server error:
8月 30 19:23:18 nixos xserver-wrapper[1460]: (EE) no screens found(EE)
8月 30 19:23:18 nixos xserver-wrapper[1460]: (EE)
8月 30 19:23:18 nixos xserver-wrapper[1460]: Please consult the The X.Org Foundation support
8月 30 19:23:18 nixos xserver-wrapper[1460]:          at http://wiki.x.org
8月 30 19:23:18 nixos xserver-wrapper[1460]:  for help.
8月 30 19:23:18 nixos xserver-wrapper[1460]: (EE) Please also check the log file at "/dev/null" for additional information.
8月 30 19:23:18 nixos xserver-wrapper[1460]: (EE)
8月 30 19:23:18 nixos xserver-wrapper[1460]: (EE) Server terminated with error (1). Closing log file.
8月 30 19:23:18 nixos sddm[1356]: Failed to read display number from pipe
8月 30 19:23:18 nixos sddm[1356]: Display server stopping...
8月 30 19:23:18 nixos sddm[1356]: Attempt 3 starting the Display server on vt 2 failed
8月 30 19:23:18 nixos sddm[1356]: Could not start Display server on vt 2
8月 30 19:23:19 nixos systemd[1]: Finished Network Manager Wait Online.
```
