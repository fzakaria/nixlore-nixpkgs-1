From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wemeet: Crash on wayland when camera activated
Date: Thu, 06 Nov 2025 08:39:04 +0000
Message-ID: <421983.c3495882713@nixpkgs.nixlore.dev>
In-Reply-To: <421983@nixpkgs.nixlore.dev>
References: <421983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421983#issuecomment-3495882713
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated wemeet to 3.26.10.400 (https://github.com/NixOS/nixpkgs/pull/458022), can you try if wemeet still crash on nixpkgs-unstable?

You can get it by

``` bash
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/8d468b88002a05348ff23a9a727abdcd6337759d#wemeet
./result/bin/wemeet-xwayland
```
