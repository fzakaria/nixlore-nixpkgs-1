From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-kde-theme: update to 20220823-unstable-2023-07-15
Date: Wed, 09 Jul 2025 09:51:03 +0000
Message-ID: <423691.rc2194580104@nixpkgs.nixlore.dev>
In-Reply-To: <423691.rc2193988830@nixpkgs.nixlore.dev>
References: <423691@nixpkgs.nixlore.dev> <423691.rc2193988830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423691#discussion_r2194580104
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-kde-theme/package.nix b/pkgs/by-name/ma/materia-kde-theme/package.nix
> @@ -6,13 +6,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "materia-kde-theme";
> -  version = "20220714";
> +  version = "20220823+unstable-2023-07-15";

I'm only aware of Nerd fonts having NERD+ORIGINAL version format. But the X-unstable-DATE is only allowed with a hyphen: https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
