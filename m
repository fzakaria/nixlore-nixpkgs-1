From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lug-helper: init at 2.18
Date: Sat, 03 Aug 2024 14:56:35 +0000
Message-ID: <331526.rc1702802330@nixpkgs.nixlore.dev>
In-Reply-To: <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
References: <331526@nixpkgs.nixlore.dev> <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331526#discussion_r1702802330
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ...
> +}:
> +let
> +  version = "2.17";
> +in
> +stdenv.mkDerivation rec {
> +  name = "lug-helper";
> +  inherit version;

- #315337
 
```suggestion
stdenv.mkDerivation (finalAttrs; {
  name = "lug-helper";
  version = "2.17";
```
