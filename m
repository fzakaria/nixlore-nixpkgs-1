From: "aspiringLich" <aspiringLich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prismlauncher`: segfault on launch
Date: Wed, 21 May 2025 00:33:33 +0000
Message-ID: <399800.c2896132773@nixpkgs.nixlore.dev>
In-Reply-To: <399800@nixpkgs.nixlore.dev>
References: <399800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399800#issuecomment-2896132773
X-GitHub-Login: aspiringLich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`prismlauncher` also segfaults for me on unstable, but stable works fine.
```
QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix
     0.000 D | Testing "/home/mainusr/.local/share/PrismLauncher/qtlogging.ini" ...
     0.000 D | Testing "/nix/store/2b61wnpw6fbdci5fac8yj2f8bcr38b81-prismlauncher-unwrapped-9.4/share/PrismLauncher/qtlogging.ini" ...
     0.000 D | Loading logging rules from: "/nix/store/2b61wnpw6fbdci5fac8yj2f8bcr38b81-prismlauncher-unwrapped-9.4/share/PrismLauncher/qtlogging.ini"
     0.000 D | Setting log rules:
     0.000 D |      "*.debug=true"
     0.000 D |      "launcher.auth.credentials.debug=false"
     0.000 D |      "launcher.task=false"
     0.000 D |      "launcher.task.net=true"
     0.000 D |      "launcher.task.net.download.debug=false"
     0.000 D |      "launcher.task.net.metacache=false"
     0.000 D |      "launcher.task.net.metacache.http=true"
     0.000 D |      "launcher.task.net.upload=true"
     0.000 D |      "qt.*.debug=false"
     0.000 D | <> Log initialized.
     0.000 D | <> No migration needed from "PolyMC"
     0.000 D | <> No migration needed from "MultiMC"
     0.000 D | Prism Launcher, © 2022-2025 Prism Launcher Contributors, © 2021-2022 PolyMC Contributors, © 2012-2021 MultiMC Contributors
     0.000 D | Version                    :  "9.4"
     0.000 D | Platform                   :  "nixpkgs"
     0.000 D | Git commit                 :  ""
     0.000 D | Git refspec                :  "refs/heads/stable"
     0.000 D | Compiled for               :  "Linux 6.6.87 x86_64"
     0.000 D | Compiled by                :  "GNU - 14.2.1"
     0.000 D | Build Artifact             :  ""
     0.000 D | Updates Enabled           :  No
     0.000 D | Work dir before adjustment :  "/home/mainusr"
     0.000 D | Work dir after adjustment  :  "/home/mainusr/.local/share/PrismLauncher"
     0.000 D | Adjusted by                :  "Persistent data path"
     0.000 D | Binary path                :  "/nix/store/2b61wnpw6fbdci5fac8yj2f8bcr38b81-prismlauncher-unwrapped-9.4/bin"
     0.000 D | Application root path      :  "/nix/store/2b61wnpw6fbdci5fac8yj2f8bcr38b81-prismlauncher-unwrapped-9.4"
     0.000 D | <> Paths set.
     0.015 D | Detected default console font: "Hack" , substitutions: ""
     0.020 D | <> Settings loaded.
     0.020 D | Detecting proxy settings...
     0.020 D | Using no proxy is an option!
     0.020 D | <> Network done.
     0.021 D | Your language is "en_US"
     0.021 D | <> Translations loaded.
     0.021 D | Started watching  "/home/mainusr/.local/share/PrismLauncher/icons"
     0.021 D | Sorting icon list...
     0.021 D | <> Instance icons initialized.
     0.021 D | [Theme] Determining System Widget Theme...
     0.021 D | [Theme] System theme seems to be: "windows"
     0.021 D | [Theme] <> Initializing Icon Themes
     0.021 D | [Theme] Loaded Built-In Icon Theme "pe_colored"
     0.022 D | [Theme] Loaded Built-In Icon Theme "pe_light"
     0.022 D | [Theme] Loaded Built-In Icon Theme "pe_dark"
     0.022 D | [Theme] Loaded Built-In Icon Theme "pe_blue"
     0.022 D | [Theme] Loaded Built-In Icon Theme "breeze_light"
     0.022 D | [Theme] Loaded Built-In Icon Theme "breeze_dark"
     0.022 D | [Theme] Loaded Built-In Icon Theme "OSX"
     0.022 D | [Theme] Loaded Built-In Icon Theme "iOS"
     0.022 D | [Theme] Loaded Built-In Icon Theme "flat"
     0.022 D | [Theme] Loaded Built-In Icon Theme "flat_white"
     0.022 D | [Theme] Loaded Built-In Icon Theme "multimc"
     0.022 D | [Theme] Icon Theme Folder Path:  "/home/mainusr/.local/share/PrismLauncher/iconthemes"
     0.022 D | [Theme] <> Icon themes initialized.
     0.022 D | [Theme] <> Initializing Widget Themes
     0.022 D | [Theme] Loading Built-in Theme: "system"
     0.022 D | [Theme] Loading Built-in Theme: "dark"
     0.022 D | [Theme] Loading Built-in Theme: "bright"
     0.022 D | [Theme] <> Initializing System Widget Themes
fish: Job 1, 'prismlauncher' terminated by signal SIGSEGV (Address boundary error)
```
