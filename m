From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 10:23:37 +0000
Message-ID: <314248.rc1613247434@nixpkgs.nixlore.dev>
In-Reply-To: <314248.patch.392ec6ad7aa1@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.patch.392ec6ad7aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1613247434
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix b/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  unpackPhase = "true";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp ${jawiki} $out/jawiki-all-titles-in-ns0.gz

Why not just make `jawiki` the `src` of the derivation?
