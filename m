From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.importmagic: fix build
Date: Sun, 17 Nov 2024 22:57:48 +0000
Message-ID: <356666.rc1845688253@nixpkgs.nixlore.dev>
In-Reply-To: <356666.rc1845639457@nixpkgs.nixlore.dev>
References: <356666@nixpkgs.nixlore.dev> <356666.rc1845639457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356666#discussion_r1845688253
X-GitHub-Login: Bot-wxt1221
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

@onny It is clear and actually it was from this issue.
