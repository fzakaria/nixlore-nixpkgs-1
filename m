From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: assembly mode fails to open because PySide2 can't be found
Date: Fri, 27 Jun 2025 18:40:57 +0000
Message-ID: <420391.c3014052995@nixpkgs.nixlore.dev>
In-Reply-To: <420391@nixpkgs.nixlore.dev>
References: <420391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420391#issuecomment-3014052995
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's FreeCAD.log:
```
﻿Msg: FreeCAD 1.0.1, Libs: 1.0.1RUnknown
(C) 2001-2025 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.

Log: Time = 2025-Jun-27 11:39:28
Log: AboutImage = freecadabout
Log: AppDataSkipVendor = true
Log: AppHomePath = /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/
Log: AppIcon = freecad
Log: AppTempPath = /tmp/
Log: BOOST_VERSION = 1_87
Log: BinPath = /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/bin/
Log: BuildRepositoryURL = Unknown
Log: BuildRevision = Unknown
Log: BuildRevisionDate = Unknown
Log: BuildVersionMajor = 1
Log: BuildVersionMinor = 0
Log: BuildVersionPoint = 1
Log: BuildVersionSuffix = 
Log: Console = 0
Log: CopyrightInfo = (C) 2001-2025 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.


Log: Debug = 0
Log: DocPath = /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/doc/
Log: EIGEN_VERSION = 3.4.0
Log: ExeName = FreeCAD
Log: ExeVendor = FreeCAD
Log: ExeVersion = 1.0.1
Log: LoggingConsole = 1
Log: LoggingFile = 1
Log: LoggingFileName = /home/awilliams/.local/share/FreeCAD/FreeCAD.log
Log: MaintainerUrl = https://www.freecad.org/wiki/Main_Page
Log: OCC_VERSION = 7.8.1
Log: PATH = /nix/store/ji7s52kwgcnya0f1y83vc6x2s6xvpkzg-libredwg-0.13.3/bin:/nix/store/iw0m116fia9ziw5ky3677qwsnzxv46gh-calculix-ccx-2.22/bin:/nix/store/i56z6cq6ic5c8042arg06fkrmm00q3r6-gmsh-4.13.1/bin:/nix/store/jgq2ci6vpxwq07xnik2dlnyyg7v0bmxv-netgen-6.2.2501/bin:/home/awilliams/.local/share/mise/installs/hk/1.1.2:/run/wrappers/bin:/home/awilliams/.nix-profile/bin:/nix/profile/bin:/home/awilliams/.local/state/nix/profile/bin:/etc/profiles/per-user/awilliams/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/nix/store/5h222rfc23nmb8fzfwnwmnd3w2a2iz8f-util-linux-2.41-bin/bin:/nix/store/qfzspli43gvgqcas21c7j42706rzlk98-newt-0.52.24/bin:/nix/store/4s589gkf8z49rwd146l9n4604q4fgpad-libnotify-0.8.6/bin:/nix/store/94lg0shvsfc845zy8gnflvpqxxiyijbz-bash-interactive-5.2p37/bin:/nix/store/73l80gfxnnchah2dzd97w42dc71dv4vx-systemd-257.6/bin:/nix/store/lgcs969m4cxy2ssnsbl2ah5rky4ifc1n-python3-3.13.4-env/bin:/nix/store/l52hchbxk9w6i9hi513vspwh2mvyp37k-dmenu-5.3/bin:/nix/store/cadx5p7c0i06gf6h84iw9mrhx56imbv0-binutils-wrapper-2.44/bin:/nix/store/7yy9x9nrvr4sfsgfhi8zb172my9iz960-hyprland-qtutils-0.1.4+date=2025-06-19_b13c748/bin:/nix/store/ykqvmhlzvsik80pm5n1nzj44innz7rqf-pciutils-3.13.0/bin:/nix/store/jxd6q6bfgilz43qmip9zxggnirnnkwci-pkgconf-wrapper-2.4.3/bin:/home/awilliams/.zsh/plugins/powerlevel10k
Log: PYSIDE_VERSION = 
Log: PYTHONPATH = /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/site-packages:/nix/store/3q3k574lh7rvk888b03pwp5bha5njgik-boost-1.87.0/lib/python3.13/site-packages:/nix/store/2n059gv204g75w7mzbnq225l7bw3qb0a-python3.13-gitpython-3.1.44/lib/python3.13/site-packages:/nix/store/b2jdi81wpmxmq91lhpnqv4sav4ck2d0f-python3.13-matplotlib-3.10.3/lib/python3.13/site-packages:/nix/store/lm8zf2azkk998zfkvjchksxkxgd5g092-python3.13-opencamlib-2023.01.11/lib/python3.13/site-packages:/nix/store/isnfxvi1dn2ks63bfd4mj7mgfmifvly6-python3.13-pivy-0.6.10/lib/python3.13/site-packages:/nix/store/iivaihrwkvav1va7zj1irvg7675z1pds-python3.13-ply-3.11/lib/python3.13/site-packages:/nix/store/hpn1l405zq8zf23zg7ibw8gynjxfpj7j-python3.13-py-slvs-1.0.6/lib/python3.13/site-packages:/nix/store/2xy4y2wh2bh7wav6h08afg4l6k3jhgb5-python3.13-pybind11-2.13.6/lib/python3.13/site-packages:/nix/store/z83d4spdmjgrclwn632xni16i2hrn5lq-python3.13-pycollada-0.9/lib/python3.13/site-packages:/nix/store/bmqq1d1vvbvjy1mgw1535hgd2xyc0klr-pyside6-6.9.1/lib/python3.13/site-packages:/nix/store/1zn2d2igcz3a584xj769millwz58bccl-python3.13-pyyaml-6.0.2/lib/python3.13/site-packages:/nix/store/w961vzfk9n1h32ammf1dz161idsadxlk-python3.13-scipy-1.15.3/lib/python3.13/site-packages:/nix/store/pv1lamnnkcvvx459ippl8jlfmkqv6w72-shiboken6-6.9.1/lib/python3.13/site-packages:/nix/store/zfd52fr476asa1vwyhypa9m88mxyylgh-python3.13-ddt-1.7.2/lib/python3.13/site-packages:/nix/store/gkqi03m6akrm9dmn56ccv6pbm3vz0vdr-python3.13-gitdb-4.0.12/lib/python3.13/site-packages:/nix/store/1mlsc1m1bxpxrdlqv879111dqs72kbh8-python3.13-smmap-6.0.0/lib/python3.13/site-packages:/nix/store/40bnrlnn7rncapfwmmkswracsbc2vbw3-python3.13-contourpy-1.3.2/lib/python3.13/site-packages:/nix/store/5nl2n9l32mf62nlvmr1qa3nd3bkgyi3i-python3.13-cycler-0.12.1/lib/python3.13/site-packages:/nix/store/kxjs6a02qxzapxhb0pgma8jj7xxrn2lm-python3.13-fonttools-4.56.0/lib/python3.13/site-packages:/nix/store/322gf43md8yn7g8yrdxdwvs22qbhcz4q-python3.13-kiwisolver-1.4.8/lib/python3.13/site-packages:/nix/store/0j59b07wp06cf6js69pwsf6gnz2l8c62-python3.13-numpy-2.3.0/lib/python3.13/site-packages:/nix/store/791w2klckm79q9c6mr49ncrbar5zi6c4-python3.13-packaging-25.0/lib/python3.13/site-packages:/nix/store/9g2njqq6h2f9lrdpdcmyyd0i5jvzhkjg-python3.13-pillow-11.2.1/lib/python3.13/site-packages:/nix/store/7b55174v8syksi9jz7zzirdv3jkppkra-python3.13-pyparsing-3.2.3/lib/python3.13/site-packages:/nix/store/0hhm909wbm8ygk9wv0mfaplhb8plr3a7-python3.13-python-dateutil-2.9.0.post0/lib/python3.13/site-packages:/nix/store/kzmwfgdva5wscz3h968vdmfls5ba3vr8-python3.13-tkinter-3.13.4/lib/python3.13/site-packages:/nix/store/y16ycpa0rm7j78xv7yf156clbryv573r-python3.13-six-1.17.0/lib/python3.13/site-packages
Log: PYTHON_VERSION = 3.13.4
Log: PythonSearchPath = /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/site-packages:/nix/store/3q3k574lh7rvk888b03pwp5bha5njgik-boost-1.87.0/lib/python3.13/site-packages:/nix/store/2n059gv204g75w7mzbnq225l7bw3qb0a-python3.13-gitpython-3.1.44/lib/python3.13/site-packages:/nix/store/b2jdi81wpmxmq91lhpnqv4sav4ck2d0f-python3.13-matplotlib-3.10.3/lib/python3.13/site-packages:/nix/store/lm8zf2azkk998zfkvjchksxkxgd5g092-python3.13-opencamlib-2023.01.11/lib/python3.13/site-packages:/nix/store/isnfxvi1dn2ks63bfd4mj7mgfmifvly6-python3.13-pivy-0.6.10/lib/python3.13/site-packages:/nix/store/iivaihrwkvav1va7zj1irvg7675z1pds-python3.13-ply-3.11/lib/python3.13/site-packages:/nix/store/hpn1l405zq8zf23zg7ibw8gynjxfpj7j-python3.13-py-slvs-1.0.6/lib/python3.13/site-packages:/nix/store/2xy4y2wh2bh7wav6h08afg4l6k3jhgb5-python3.13-pybind11-2.13.6/lib/python3.13/site-packages:/nix/store/z83d4spdmjgrclwn632xni16i2hrn5lq-python3.13-pycollada-0.9/lib/python3.13/site-packages:/nix/store/bmqq1d1vvbvjy1mgw1535hgd2xyc0klr-pyside6-6.9.1/lib/python3.13/site-packages:/nix/store/1zn2d2igcz3a584xj769millwz58bccl-python3.13-pyyaml-6.0.2/lib/python3.13/site-packages:/nix/store/w961vzfk9n1h32ammf1dz161idsadxlk-python3.13-scipy-1.15.3/lib/python3.13/site-packages:/nix/store/pv1lamnnkcvvx459ippl8jlfmkqv6w72-shiboken6-6.9.1/lib/python3.13/site-packages:/nix/store/zfd52fr476asa1vwyhypa9m88mxyylgh-python3.13-ddt-1.7.2/lib/python3.13/site-packages:/nix/store/gkqi03m6akrm9dmn56ccv6pbm3vz0vdr-python3.13-gitdb-4.0.12/lib/python3.13/site-packages:/nix/store/1mlsc1m1bxpxrdlqv879111dqs72kbh8-python3.13-smmap-6.0.0/lib/python3.13/site-packages:/nix/store/40bnrlnn7rncapfwmmkswracsbc2vbw3-python3.13-contourpy-1.3.2/lib/python3.13/site-packages:/nix/store/5nl2n9l32mf62nlvmr1qa3nd3bkgyi3i-python3.13-cycler-0.12.1/lib/python3.13/site-packages:/nix/store/kxjs6a02qxzapxhb0pgma8jj7xxrn2lm-python3.13-fonttools-4.56.0/lib/python3.13/site-packages:/nix/store/322gf43md8yn7g8yrdxdwvs22qbhcz4q-python3.13-kiwisolver-1.4.8/lib/python3.13/site-packages:/nix/store/0j59b07wp06cf6js69pwsf6gnz2l8c62-python3.13-numpy-2.3.0/lib/python3.13/site-packages:/nix/store/791w2klckm79q9c6mr49ncrbar5zi6c4-python3.13-packaging-25.0/lib/python3.13/site-packages:/nix/store/9g2njqq6h2f9lrdpdcmyyd0i5jvzhkjg-python3.13-pillow-11.2.1/lib/python3.13/site-packages:/nix/store/7b55174v8syksi9jz7zzirdv3jkppkra-python3.13-pyparsing-3.2.3/lib/python3.13/site-packages:/nix/store/0hhm909wbm8ygk9wv0mfaplhb8plr3a7-python3.13-python-dateutil-2.9.0.post0/lib/python3.13/site-packages:/nix/store/kzmwfgdva5wscz3h968vdmfls5ba3vr8-python3.13-tkinter-3.13.4/lib/python3.13/site-packages:/nix/store/y16ycpa0rm7j78xv7yf156clbryv573r-python3.13-six-1.17.0/lib/python3.13/site-packages:/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python313.zip:/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13:/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/lib-dynload
Log: QT_VERSION = 6.9.0
Log: RunMode = Gui
Log: SMESH_VERSION = 7.7.1.0
Log: SplashAlignment = Bottom|Left
Log: SplashInfoColor = #000000
Log: SplashInfoPosition = 6,75
Log: SplashScreen = freecadsplash
Log: SplashTextColor = #418FDE
Log: SplashWarningColor = #CA333B
Log: StartWorkbench = PartDesignWorkbench
Log: SystemParameter = /home/awilliams/.config/FreeCAD/system.cfg
Log: UserAppData = /home/awilliams/.local/share/FreeCAD/
Log: UserCachePath = /home/awilliams/.cache/FreeCAD/Cache/
Log: UserConfigPath = /home/awilliams/.config/FreeCAD/
Log: UserHomePath = /home/awilliams
Log: UserMacroPath = /home/awilliams/.local/share/FreeCAD/Macro/
Log: UserParameter = /home/awilliams/.config/FreeCAD/user.cfg
Log: Verbose = 
Log: XERCESC_VERSION = 3.3.0
Log: Create Application
Log: Run App init script
Log: Init: starting App::FreeCADInit.py
Log: Init:   Searching for modules...
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Draft... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Web... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Start... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Tux(Init.py not found)... ignore
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Idf... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Part... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/AddonManager... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Fem... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Plot(Init.py not found)... ignore
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Robot... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Material... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Measure... done
Log: Drawing became obsolete in 0.17; consider using TechDraw instead.
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Drawing... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Help(Init.py not found)... ignore
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Assembly... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/MeshPart... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Surface... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Points... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/ReverseEngineering... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/CAM... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Mesh... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Show(Init.py not found)... ignore
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/BIM... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Sketcher... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/OpenSCAD... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Import... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/PartDesign... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/TechDraw... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Spreadsheet... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Test... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Inspection... done
Log: Init:      Initializing /home/awilliams/.local/share/FreeCAD/Mod/ModernUI(Init.py not found)... ignore
Log: Init:      Initializing /home/awilliams/.local/share/FreeCAD/Mod/sheetmetal/./(Init.py not found)... ignore
Log: Using /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod as module path!
Log: System path after init:
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/bin
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Draft
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Web
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Start
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Tux
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Idf
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Part
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/AddonManager
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Fem
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Plot
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Robot
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Material
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Measure
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Drawing
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Help
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Assembly
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/MeshPart
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Surface
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Points
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/ReverseEngineering
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/CAM
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Mesh
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Show
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/BIM
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Sketcher
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/OpenSCAD
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Import
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/PartDesign
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/TechDraw
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Spreadsheet
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Test
Log:    /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Inspection
Log:    /home/awilliams/.local/share/FreeCAD/Mod/Dracula
Log:    /home/awilliams/.local/share/FreeCAD/Mod/FreeCAD-themes
Log:    /home/awilliams/.local/share/FreeCAD/Mod/ModernUI
Log:    /home/awilliams/.local/share/FreeCAD/Mod/sheetmetal
Log:    /home/awilliams/.local/share/FreeCAD/Mod/sheetmetal/./
Log:    /nix/store/ji7s52kwgcnya0f1y83vc6x2s6xvpkzg-libredwg-0.13.3/bin
Log:    /nix/store/iw0m116fia9ziw5ky3677qwsnzxv46gh-calculix-ccx-2.22/bin
Log:    /nix/store/i56z6cq6ic5c8042arg06fkrmm00q3r6-gmsh-4.13.1/bin
Log:    /nix/store/jgq2ci6vpxwq07xnik2dlnyyg7v0bmxv-netgen-6.2.2501/bin
Log:    /home/awilliams/.local/share/mise/installs/hk/1.1.2
Log:    /run/wrappers/bin
Log:    /home/awilliams/.nix-profile/bin
Log:    /nix/profile/bin
Log:    /home/awilliams/.local/state/nix/profile/bin
Log:    /etc/profiles/per-user/awilliams/bin
Log:    /nix/var/nix/profiles/default/bin
Log:    /run/current-system/sw/bin
Log:    /nix/store/5h222rfc23nmb8fzfwnwmnd3w2a2iz8f-util-linux-2.41-bin/bin
Log:    /nix/store/qfzspli43gvgqcas21c7j42706rzlk98-newt-0.52.24/bin
Log:    /nix/store/4s589gkf8z49rwd146l9n4604q4fgpad-libnotify-0.8.6/bin
Log:    /nix/store/94lg0shvsfc845zy8gnflvpqxxiyijbz-bash-interactive-5.2p37/bin
Log:    /nix/store/73l80gfxnnchah2dzd97w42dc71dv4vx-systemd-257.6/bin
Log:    /nix/store/lgcs969m4cxy2ssnsbl2ah5rky4ifc1n-python3-3.13.4-env/bin
Log:    /nix/store/l52hchbxk9w6i9hi513vspwh2mvyp37k-dmenu-5.3/bin
Log:    /nix/store/cadx5p7c0i06gf6h84iw9mrhx56imbv0-binutils-wrapper-2.44/bin
Log:    /nix/store/7yy9x9nrvr4sfsgfhi8zb172my9iz960-hyprland-qtutils-0.1.4+date=2025-06-19_b13c748/bin
Log:    /nix/store/ykqvmhlzvsik80pm5n1nzj44innz7rqf-pciutils-3.13.0/bin
Log:    /nix/store/jxd6q6bfgilz43qmip9zxggnirnnkwci-pkgconf-wrapper-2.4.3/bin
Log:    /home/awilliams/.zsh/plugins/powerlevel10k
Log: Init: App::FreeCADInit.py done
Log: Init: Creating Gui::Application and QApplication
Log: Local server 'FreeCAD' started
Log: OpenGL version is: 4.6 (4.6 (Compatibility Profile) Mesa 25.1.4)
Log: Run Gui init script
Log: Init: Running FreeCADGuiInit.py start script...
Log: Init:   Searching modules...
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Draft... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Web(InitGui.py not found)... ignore
Log: Loading GUI of Start module... Log: done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Start... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Tux... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Idf(InitGui.py not found)... ignore
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Part... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/AddonManager... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Fem... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Plot(InitGui.py not found)... ignore
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Robot... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Material... done
Log: Loading Material module... done
Log: Module: Part
Log: Loading Part module... done
Log: Loading Measure module... done
Log: Loading GUI of Measure module... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Measure... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Drawing... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Help... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Assembly... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/MeshPart... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Surface... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Points... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/ReverseEngineering... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/CAM... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Mesh... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Show(InitGui.py not found)... ignore
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/BIM... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Sketcher... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/OpenSCAD... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Import... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/PartDesign... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/TechDraw... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Spreadsheet... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Test... done
Log: Init:      Initializing /nix/store/bzw6s676076z1y5s5q4kxnljdhf9x7kr-freecad-1.0.1/Mod/Inspection... done
Log: Init:      Initializing /home/awilliams/.local/share/FreeCAD/Mod/ModernUI... failed
Log: ----------------------------------------------------------------------------------------------------
Log: Traceback (most recent call last):
  File "<string>", line 142, in RunInitGuiPy
  File "/home/awilliams/.local/share/FreeCAD/Mod/ModernUI/InitGui.py", line 24, in <module>
    import FCBinding
  File "/home/awilliams/.local/share/FreeCAD/Mod/ModernUI/FCBinding.py", line 24, in <module>
    from menu.ModernMenu import QModernMenu
  File "/home/awilliams/.local/share/FreeCAD/Mod/ModernUI/menu/ModernMenu.py", line 25, in <module>
    from PySide2 import QtCore, QtGui, QtWidgets
ModuleNotFoundError: No module named 'PySide2'
Log: ----------------------------------------------------------------------------------------------------
Err: During initialization the error "No module named 'PySide2'" occurred in /home/awilliams/.local/share/FreeCAD/Mod/ModernUI/InitGui.py
Err: Please look into the log file for further information
Log: Loading Mesh module... done
Log: Init:      Initializing /home/awilliams/.local/share/FreeCAD/Mod/sheetmetal/./... done
Log: All modules with GUIs using InitGui.py are now initialized
Log: All modules with GUIs initialized using pkgutil are now initialized
Log: Init: Loading FreeCAD GUI
Log: Init: Running FreeCADGuiInit.py start script... done
Log: Init: Activating default workbench PartDesignWorkbench
Log: Loading Sketcher module... done
Log: Loading PartDesign module... done
Log: Loading GUI of Material module... done
Log: Loading GUI of Part module... done
Log: Loading GUI of Sketcher module... done
Log: Loading GUI of PartDesign module... done
Log: Init: Showing main window
Log: Main window restored
Log: Show main window
Log: Toolbars restored
Log: Couldn't connect to spacenav daemon. Please ignore if you don't have a spacemouse.
Log: Init: Entering event loop
Log: Init: Executing event loop...
Log: Init: Processing command line files
Log: Hide main window
Log: Finish: Event loop left
Log: Destruct Gui::Application
Log: Couldn't disconnect from spacenav daemon
Log: FreeCAD terminating...
Log: Saving system parameter...
Log: Saving system parameter...done
Log: Saving user parameter...
Log: Saving user parameter...done
```
