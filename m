From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Mon, 07 Oct 2024 06:12:39 +0000
Message-ID: <345954.rc1789560014@nixpkgs.nixlore.dev>
In-Reply-To: <345954.rc1789303659@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev> <345954.rc1789303659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#discussion_r1789560014
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  outputs = [
> +    "bin"
> +    "out"
> +    "dev"
> +    "man"
> +  ] ++ lib.optional (externalEtc != null) "etc";
> +
> +  passthru.fetchxrd = callPackage ./fetchxrd.nix { xrootd = finalAttrs.finalPackage; };

Done
