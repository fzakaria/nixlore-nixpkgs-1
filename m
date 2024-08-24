From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pydy: drop nose dependency
Date: Sat, 24 Aug 2024 06:14:55 +0000
Message-ID: <336241.rc1729780085@nixpkgs.nixlore.dev>
In-Reply-To: <336241.patch.ad79eb47c279@nixpkgs.nixlore.dev>
References: <336241@nixpkgs.nixlore.dev> <336241.patch.ad79eb47c279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336241#discussion_r1729780085
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydy/default.nix b/pkgs/development/python-modules/pydy/default.nix
> @@ -6,47 +6,53 @@
> [...]
>      inherit pname version;
>      hash = "sha256-aaRinJMGR8v/OVkeSp1hA4+QLOrmDWq50wvA6b/suvk=";
>    };
>  
> +  build-system = [ setuptools ];
> +
> +  patches = [
> +    # Migrate tests to pytest

Do we need to remove it at the next bump ? Maybe it would be nice to mention it.
