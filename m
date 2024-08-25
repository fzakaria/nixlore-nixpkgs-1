From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scalene: 1.5.43.2 -> 1.5.44.1
Date: Sun, 25 Aug 2024 01:47:18 +0000
Message-ID: <337099.rc1730193732@nixpkgs.nixlore.dev>
In-Reply-To: <337099.rc1730172834@nixpkgs.nixlore.dev>
References: <337099@nixpkgs.nixlore.dev> <337099.rc1730172834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337099#discussion_r1730193732
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -2,33 +2,65 @@
> [...]
>  
> +  printf-src = fetchFromGitHub {
> +    owner = "mpaland";
> +    repo = "printf";
> +    name = "printf";
> +    rev = "v4.0.0";
> +    sha256 = "sha256-tgLJNJw/dJGQMwCmfkWNBvHB76xZVyyfVVplq7aSJnI=";
> +  };

Doh, of course! Thank you.
