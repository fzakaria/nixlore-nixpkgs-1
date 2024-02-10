From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ols: nightly-2023-11-04 -> nightly-2024-02-09
Date: Sat, 10 Feb 2024 20:45:18 +0000
Message-ID: <287577.rc1485268368@nixpkgs.nixlore.dev>
In-Reply-To: <287577.rc1485072363@nixpkgs.nixlore.dev>
References: <287577@nixpkgs.nixlore.dev> <287577.rc1485072363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287577#discussion_r1485268368
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "ols";
> -  version = "nightly-2023-11-04";
> +  version = "nightly-2024-02-09";

Since the "nightly" tag is a moving target, it can't be used as a (static) tag.
Therefore it falls on the "default" case of `0-unstable-...`
