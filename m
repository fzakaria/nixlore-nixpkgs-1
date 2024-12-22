From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chez-matchable: prevent auto update
Date: Sun, 22 Dec 2024 18:31:05 +0000
Message-ID: <365624.rc1895019007@nixpkgs.nixlore.dev>
In-Reply-To: <365624.patch.68318b5b5778@nixpkgs.nixlore.dev>
References: <365624@nixpkgs.nixlore.dev> <365624.patch.68318b5b5778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365624#discussion_r1895019007
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chez-matchable/package.nix b/pkgs/by-name/ch/chez-matchable/package.nix
> @@ -7,13 +7,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "chez-matchable";
> -  version = "0.2";
> +  version = "20160306";

Downgrade!
