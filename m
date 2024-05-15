From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.uproot: 5.3.2 -> 5.3.6, python311Packages.coffea: 2024.4.1 -> 2024.5.0
Date: Wed, 15 May 2024 05:58:25 +0000
Message-ID: <307316.rc1600985669@nixpkgs.nixlore.dev>
In-Reply-To: <307316.rc1600295418@nixpkgs.nixlore.dev>
References: <307316@nixpkgs.nixlore.dev> <307316.rc1600295418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307316#discussion_r1600985669
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
> @@ -41,20 +41,15 @@ buildPythonPackage rec {
> [...]
> -  nativeBuildInputs = [
> +  build-system = [
>      hatchling
>      hatch-vcs
>    ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [

Good catch, done.
