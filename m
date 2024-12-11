From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] cvs: fetch up to date version of the debian patchset
Date: Wed, 11 Dec 2024 13:12:21 +0000
Message-ID: <364035.rc1880174425@nixpkgs.nixlore.dev>
In-Reply-To: <364035.rc1879072400@nixpkgs.nixlore.dev>
References: <364035@nixpkgs.nixlore.dev> <364035.rc1879072400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364035#discussion_r1880174425
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cv/cvs/package.nix b/pkgs/by-name/cv/cvs/package.nix
> @@ -1,8 +1,12 @@
> [...]
> +let
> +  debianRevision = "real-30";
> +in
>  
>  stdenv.mkDerivation rec {
>    pname = "cvs";
> -  version = "1.12.13";
> +  version = "1.12.13+${debianRevision}";

Good catch, I've fixed that!
