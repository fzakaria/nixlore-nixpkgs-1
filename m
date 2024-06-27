From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.141.2
Date: Thu, 27 Jun 2024 12:09:00 +0000
Message-ID: <317564.c2194518996@nixpkgs.nixlore.dev>
In-Reply-To: <317564@nixpkgs.nixlore.dev>
References: <317564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317564#issuecomment-2194518996
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good now @PedroHLC !

```
gaetan in 🌐 cuda in nixpkgs on  zed took 19m20s 
❯ nix-build -A zed-editor
/nix/store/0cd70ddjympqkp9d3l12n7mzl89rnyc9-zed-0.141.2

gaetan in 🌐 cuda in nixpkgs on  zed 
❯ cat result/share/applications/zed.desktop 
[Desktop Entry]
Version=1.0
Type=Application
Name=Zed
GenericName=Text Editor
Comment=A high-performance, multiplayer code editor.
TryExec=zed
StartupNotify=true
Exec=zed 
Icon=zed
Categories=Utility;TextEditor;Development;IDE;
Keywords=zed;
MimeType=text/plain;inode/directory;
