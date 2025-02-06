From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_oc: add driver runpath hook
Date: Thu, 06 Feb 2025 22:49:44 +0000
Message-ID: <377684.rc1945582608@nixpkgs.nixlore.dev>
In-Reply-To: <377684.patch.d1e4dfa05782@nixpkgs.nixlore.dev>
References: <377684@nixpkgs.nixlore.dev> <377684.patch.d1e4dfa05782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377684#discussion_r1945582608
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia_oc/package.nix b/pkgs/by-name/nv/nvidia_oc/package.nix
> @@ -1,6 +1,7 @@
>  {
> -  lib,
> +  autoAddDriverRunpath,
>    fetchFromGitHub,
> +  lib,

Please, leave `lib` and the rest of inputs sorted by order of use in the derivation.
