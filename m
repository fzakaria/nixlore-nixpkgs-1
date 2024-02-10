From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ols: nightly-2023-11-04 -> nightly-2024-02-09
Date: Sat, 10 Feb 2024 13:10:48 +0000
Message-ID: <287577.rc1485104328@nixpkgs.nixlore.dev>
In-Reply-To: <287577.rc1485072363@nixpkgs.nixlore.dev>
References: <287577@nixpkgs.nixlore.dev> <287577.rc1485072363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287577#discussion_r1485104328
X-GitHub-Login: Astavie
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

ols specifically calls their nightly tag `nightly`, which is why I opted to calling it nightly instead of unstable initially. is `unstable` then still preferred?
