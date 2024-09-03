From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Tue, 03 Sep 2024 20:03:03 +0000
Message-ID: <302959.rc1742617548@nixpkgs.nixlore.dev>
In-Reply-To: <302959.patch.798293f5ace1@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.patch.798293f5ace1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1742617548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
> @@ -15,7 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "etherlab.org";
>      repo = "ethercat";
>      rev = "refs/tags/${finalAttrs.version}";
> -    hash = "sha256-fvuyADZzH1lHo1TkGd9s3n2n8y9vsGgs/ZOakIw48WI=";
> +    hash = "sha256-w1aoznLjCHh+dN2fyfpKpzq68B4D/rert2XFpTxk/F4=";
> +    fetchSubmodules = true;
> +    leaveDotGit = true;

Can't we mock the git information? this is now likely sometimes unreproducible
