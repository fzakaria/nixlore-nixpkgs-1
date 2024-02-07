From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Wed, 07 Feb 2024 20:13:44 +0000
Message-ID: <277531.rc1482029787@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477346449@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477346449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1482029787
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "xdg-desktop-portal-termfilechooser";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "nani8ot";

This is also something which I just left as is from @nani8ot's original package. Thinking about this again, this should probably be the original project with the [two commits](https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/compare/main...nani8ot:xdg-desktop-portal-termfilechooser:main) done by @nani8ot applied as patches, as an [pr](https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/pull/9) has already been opened for them
