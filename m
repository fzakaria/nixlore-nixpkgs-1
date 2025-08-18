From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 18 Aug 2025 08:47:10 +0000
Message-ID: <409797.rc2281718471@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2257915102@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2257915102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2281718471
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -484,4 +489,226 @@ rec {
> [...]
> +  */
> +  cpeFullVersionWithVendor = vendor: version: {
> +    inherit vendor version;
> +    update = "*";
> +  };
> +
> +  /**
> +    `tryEval` version of [`lib.meta.cpePatchVersionInUpdateWithVendor`](#function-library-lib.meta.cpePatchVersionInUpdateWithVendor). If `cpePatchVersionInUpdateWithVendor` succeeds, returns an attribute set with `success` set to `true` and `value` set to the result. Otherwise, `success` is set to `false` and `error` is set to the string representation of the error.

Applied.
