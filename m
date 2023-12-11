From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] highs: init at 1.6.0
Date: Mon, 11 Dec 2023 11:37:54 +0000
Message-ID: <273289.rc1422342873@nixpkgs.nixlore.dev>
In-Reply-To: <273289.patch.4c7f26920eae@nixpkgs.nixlore.dev>
References: <273289@nixpkgs.nixlore.dev> <273289.patch.4c7f26920eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273289#discussion_r1422342873
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highs/package.nix b/pkgs/by-name/hi/highs/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, stdenv
> +, cmake
> +, fetchFromGitHub
> +}:
> +
> +lib.makeOverridable stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
