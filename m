From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.importmagic: fix build
Date: Sun, 17 Nov 2024 20:41:23 +0000
Message-ID: <356666.rc1845639457@nixpkgs.nixlore.dev>
In-Reply-To: <356666.patch.6353656e546c@nixpkgs.nixlore.dev>
References: <356666@nixpkgs.nixlore.dev> <356666.patch.6353656e546c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356666#discussion_r1845639457
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importmagic/default.nix b/pkgs/development/python-modules/importmagic/default.nix
> @@ -13,19 +13,24 @@ buildPythonPackage rec {
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "3f7757a5b74c9a291e20e12023bb3bf71bc2fa3adfb15a08570648ab83eaf8d8";
> +    hash = "sha256-P3dXpbdMmikeIOEgI7s79xvC+jrfsVoIVwZIq4Pq+Ng=";
>    };
>  
> +  patches = [
> +    # https://github.com/alecthomas/importmagic/issues/67

Could you please add comment on what this patch does exactly
