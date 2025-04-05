From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.8 -> 2.14.3
Date: Sat, 05 Apr 2025 08:41:44 +0000
Message-ID: <396195.c2780595912@nixpkgs.nixlore.dev>
In-Reply-To: <396195@nixpkgs.nixlore.dev>
References: <396195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2780595912
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/c06f70b0-2d3f-491e-a169-c806cc8062c8)
```
pkgs/test/buildFHSEnv/default.nix
83:      (getSharedObjectFromDebian "libxml2.so.2.9.14" (fetchurl {

pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
45:    (lib.getLib libxml2) # libxml2.so.2

pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
161:+            libxml2.so.2 => @nixStoreDir@/72mxkk74cv266snkjpz1kwl1i2rg8rpc-libxml2-2.9.8/lib/libxml2.so.2 (0x00007f0ee119c000)
```
quick search for [breaking change](https://github.com/NixOS/nixpkgs/pull/394517#issuecomment-2764474587)
How can we solve this?
