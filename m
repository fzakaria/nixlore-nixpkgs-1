From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Thu, 20 Mar 2025 23:30:23 +0000
Message-ID: <384323.rc2006603295@nixpkgs.nixlore.dev>
In-Reply-To: <384323.rc2006599007@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev> <384323.rc2006599007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#discussion_r2006603295
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -1,102 +1,78 @@
> [...]
> -        postPatch = null;
> -      })
> -    else
> -      null;
> -in
> -rustPlatform.buildRustPackage {
> -  inherit pname version;
> +  version = "0-nightly-2025-03-18";

While historically there have been plenty of counterexamples, and I think until recently `buildRustPackage` didn't support this nomenclature... The nixpkgs guidelines specifically do require a digit prefix.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
