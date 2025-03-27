From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalplatform: init at 2.4.0-unstable-2025-03-23
Date: Thu, 27 Mar 2025 16:16:25 +0000
Message-ID: <392260.rc2017042154@nixpkgs.nixlore.dev>
In-Reply-To: <392260.patch.8da62125ef77@nixpkgs.nixlore.dev>
References: <392260@nixpkgs.nixlore.dev> <392260.patch.8da62125ef77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392260#discussion_r2017042154
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  graphviz,
> +  openssl,
> +  cmocka,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "globalplatform";
> +  version = "2.4.0-unreleased";

From https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning:

> - If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format.
