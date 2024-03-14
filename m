From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Thu, 14 Mar 2024 19:33:40 +0000
Message-ID: <293817.rc1525398264@nixpkgs.nixlore.dev>
In-Reply-To: <293817.rc1514932993@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.rc1514932993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1525398264
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    repo = "your_spotify";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-umm7J5ADY2fl+tjs6Qeda5MX2P55u0eCqwW+DWLK8Kc=";
> +  };
> +  client = callPackage ./client.nix {inherit src version;};
> +in
> +  mkYarnPackage rec {
> +    inherit version src;

I've set pname on both packages.
