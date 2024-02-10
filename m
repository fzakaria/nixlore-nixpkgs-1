From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ols: nightly-2023-11-04 -> nightly-2024-02-09
Date: Sat, 10 Feb 2024 15:09:12 +0000
Message-ID: <287577.rc1485160486@nixpkgs.nixlore.dev>
In-Reply-To: <287577.rc1485072363@nixpkgs.nixlore.dev>
References: <287577@nixpkgs.nixlore.dev> <287577.rc1485072363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287577#discussion_r1485160486
X-GitHub-Login: thiagokokada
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

I mean, a stable nightly tag. From what I understood this is always changing right?
