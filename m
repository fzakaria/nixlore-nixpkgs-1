From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.connexion: 3.1.0 -> 3.2.0
Date: Wed, 08 Jan 2025 12:36:24 +0000
Message-ID: <372115.rc1907119261@nixpkgs.nixlore.dev>
In-Reply-To: <372115.patch.4fdc071afb67@nixpkgs.nixlore.dev>
References: <372115@nixpkgs.nixlore.dev> <372115.patch.4fdc071afb67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372115#discussion_r1907119261
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
> @@ -44,14 +44,9 @@ buildPythonPackage rec {
> [...]
>      tag = version;
> -    hash = "sha256-rngQDU9kXw/Z+Al0SCVnWN8xnphueTtZ0+xPBR5MbEM=";
> +    hash = "sha256-ruwpA2yd7FRME1FvYrZh0EOnhmQ26YVouXzpVD9ph6g=";
>    };
>  
> -  patches = [
> -    # A really small Part of https://github.com/spec-first/connexion/pull/1992 Will fix check on newest dependencies
> -    ./0001-Part-of-1992.patch

It is not merged. If it can be built, ignore me.

UPD: build successfully.
