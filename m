From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Fri, 18 Oct 2024 13:06:36 +0000
Message-ID: <349436.rc1806463618@nixpkgs.nixlore.dev>
In-Reply-To: <349436.rc1805717585@nixpkgs.nixlore.dev>
References: <349436@nixpkgs.nixlore.dev> <349436.rc1805717585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349436#discussion_r1806463618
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

No it is with the original, I didn't get an updated sha256 when I ran that command.
