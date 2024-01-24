From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzdb: init at 0-unstable-2020-02-26
Date: Wed, 24 Jan 2024 23:10:20 +0000
Message-ID: <283290.rc1465654886@nixpkgs.nixlore.dev>
In-Reply-To: <283290.rc1465654466@nixpkgs.nixlore.dev>
References: <283290@nixpkgs.nixlore.dev> <283290.rc1465654466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283290#discussion_r1465654886
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzdb/package.nix b/pkgs/by-name/fu/fuzzdb/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenvNoCC
> +}:
> +
> +stdenvNoCC.mkDerivation  {
> +  pname = "fuzzdb";
> +  version = "475.5656ab2";

Makes sense, thanks.
