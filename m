From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cypari: init at 2.5.5
Date: Wed, 28 May 2025 19:32:31 +0000
Message-ID: <411812.rc2112612843@nixpkgs.nixlore.dev>
In-Reply-To: <411812.rc2112480926@nixpkgs.nixlore.dev>
References: <411812@nixpkgs.nixlore.dev> <411812.rc2112480926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411812#discussion_r2112612843
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "3-manifolds";
> +    repo = "CyPari";
> +    tag = "${version}_as_released";
> +    hash = "sha256:0ikglb00ll3zyw46mipc6j53jh2j2avm41929hj667h3mga4x7s4";
> +  };
> +
> +  pariVersion = "pari-2.15.4";
> +  pariSrc = fetchurl {

Not only for the version
