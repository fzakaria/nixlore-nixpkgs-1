From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Fri, 18 Oct 2024 02:11:29 +0000
Message-ID: <349436.rc1805723393@nixpkgs.nixlore.dev>
In-Reply-To: <349436.rc1805717585@nixpkgs.nixlore.dev>
References: <349436@nixpkgs.nixlore.dev> <349436.rc1805717585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349436#discussion_r1805723393
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, kernel }:
>  let
> -  version = "1.0.2";
> +  version = "1.0.4";
>    sha256 = "sha256-DWUjQmoojkzFv1p4Xyt0kOwwqQ216ocO5yR/ujhhMPA=";

I had been using `nix-build -A packageName` for my COSMIC packages but lately using `nix-update` to make it less manual. I'll update this now.
