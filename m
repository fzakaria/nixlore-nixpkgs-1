From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mindustry category fix
Date: Wed, 08 May 2024 23:56:54 +0000
Message-ID: <310231.c2101681380@nixpkgs.nixlore.dev>
In-Reply-To: <310231@nixpkgs.nixlore.dev>
References: <310231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310231#issuecomment-2101681380
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run the passthru tests (`nix-build --attr pkgs.mindustry.passthru.tests`) but I haven't been able to work out how to build my (flake) NixOS system using my local copy of nixpkgs.

Though the generated .desktop file is
```
[Desktop Entry]
Categories=Game
Exec=mindustry
Icon=mindustry
Name=Mindustry
Type=Application
Version=1.4
```
which is what I expected
