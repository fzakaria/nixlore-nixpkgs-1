From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDocker: 5.4 -> 6.2
Date: Fri, 24 Jan 2025 12:59:19 +0000
Message-ID: <374973.rc1928645171@nixpkgs.nixlore.dev>
In-Reply-To: <374973.patch.b16f9da3b2da@nixpkgs.nixlore.dev>
References: <374973@nixpkgs.nixlore.dev> <374973.patch.b16f9da3b2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374973#discussion_r1928645171
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdocker/package.nix b/pkgs/by-name/kd/kdocker/package.nix
> @@ -2,49 +2,36 @@
> [...]
> +  perl, # For pod2man
> +  qt6,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "kdocker";
> -  version = "5.4";
> +  version = "6.2";

@r-ryantm may be able to automatically generate update PRs (and notify you) if you add an [update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates)
