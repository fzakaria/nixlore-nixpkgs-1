From: "satk0" <satk0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package request] Qt Design Studio
Date: Mon, 14 Jul 2025 22:09:39 +0000
Message-ID: <419978.c3071183701@nixpkgs.nixlore.dev>
In-Reply-To: <419978@nixpkgs.nixlore.dev>
References: <419978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419978#issuecomment-3071183701
X-GitHub-Login: satk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I managed to get it fully build but when I run it I still get the following error:
```sh
[1:adam@nixos:/mnt/hd1/programs/opensource/mine/qt-installer-nix]$ nix run 
warning: Git tree '/mnt/hd1/programs/opensource/mine/qt-installer-nix' is dirty
Warning: No themes found in installation:  "/share/qtcreator/themes"
qtc.extensionsystem.plugin: [ Core ] Plugin error: Plugin initialization failed: No themes found in installation.
qtc.extensionsystem.plugin: [ TextEditor ] Plugin error: Cannot load plugin because dependency failed to load: Core(4.7.2)
Reason: Plugin initialization failed: No themes found in installation.
qtc.extensionsystem.plugin: [ ProjectExplorer ] Plugin error: Cannot load plugin because dependency failed to load: TextEditor(4.7.2)
Reason: Cannot load plugin because dependency failed to load: Core(4.7.2)
Reason: Plugin initialization failed: No themes found in installation.
qtc.extensionsystem.plugin: [ ResourceEditor ] Plugin error: Cannot load plugin because dependency failed to load: ProjectExplorer(4.7.2)
Reason: Cannot load plugin because dependency failed to load: TextEditor(4.7.2)
Reason: Cannot load plugin because dependency failed to load: Core(4.7.2)
Reason: Plugin initialization failed: No themes found in installation.
qtc.extensionsystem.plugin: [ QtSupport ] Plugin error: Cannot load plugin because dependency failed to load: ProjectExplorer(4.7.2)
Reason: Cannot load plugin because dependency failed to load: TextEditor(4.7.2)
Reason: Cannot load plugin because dependency failed to load: Core(4.7.2)
```

I've built only qds without `qtquickdesigner-components`, I don't know what's the issue here, will be great if you can please help 🙏
