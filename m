From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Fri, 18 Oct 2024 02:32:03 +0000
Message-ID: <349436.rc1805750867@nixpkgs.nixlore.dev>
In-Reply-To: <349436.rc1805717585@nixpkgs.nixlore.dev>
References: <349436@nixpkgs.nixlore.dev> <349436.rc1805717585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349436#discussion_r1805750867
X-GitHub-Login: khumba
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

Nice, but is that with the sha256 update?  If not then I expect you will see the 1.0.2 code if you look in `/nix/store/zmahjcp2d5pddxi53mhk2fx2mjmhxxy7-source`.
