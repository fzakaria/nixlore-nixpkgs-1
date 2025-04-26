From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Sat, 26 Apr 2025 17:45:59 +0000
Message-ID: <398141.rc2061510783@nixpkgs.nixlore.dev>
In-Reply-To: <398141.rc2061497215@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.rc2061497215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2061510783
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -161,6 +169,8 @@ stdenv.mkDerivation (finalAttrs: {
>        mdbook-linkcheck
>        doxygen
>      ]
> +    ++ lib.optionals (hasDtraceSupport && withDtrace) [ systemtap ]

Thank you for making me aware that this exists now.
