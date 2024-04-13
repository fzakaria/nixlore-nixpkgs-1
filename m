From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 4d-minesweeper: Init at 2.0
Date: Sat, 13 Apr 2024 21:30:48 +0000
Message-ID: <303710.rc1564266454@nixpkgs.nixlore.dev>
In-Reply-To: <303710.patch.5a7fd60a2dd0@nixpkgs.nixlore.dev>
References: <303710@nixpkgs.nixlore.dev> <303710.patch.5a7fd60a2dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303710#discussion_r1564266454
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/4d/4d-minesweeper/package.nix b/pkgs/by-name/4d/4d-minesweeper/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +, libXrender
> +, libglvnd
> +, libpulseaudio
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "4D-Minesweeper";

```suggestion
  pname = "4d-minesweeper";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
