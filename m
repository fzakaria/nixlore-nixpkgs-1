From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.4.1 -> 3.6.1
Date: Sun, 01 Dec 2024 15:01:01 +0000
Message-ID: <359282.rc1864921664@nixpkgs.nixlore.dev>
In-Reply-To: <359282.patch.efc130177781@nixpkgs.nixlore.dev>
References: <359282@nixpkgs.nixlore.dev> <359282.patch.efc130177781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359282#discussion_r1864921664
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -5,17 +5,18 @@
> [...]
>      owner = "hhd-dev";
>      repo = "hhd";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-hup9G4pTlTl68zLzhaDmH7nV8fp/I94Nuis68B8K2wY=";
> +    hash = "sha256-IdpSRb66G+WzTv/BC29r2OjO1b4VdWbV6OSzOoiFAO0=";
>    };
>  
>    propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3Packages; [
```
