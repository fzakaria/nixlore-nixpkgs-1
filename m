From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ternimal: init at 0.1.0-unstable-2017-12-31
Date: Wed, 03 Apr 2024 23:56:11 +0000
Message-ID: <301145.rc1550656023@nixpkgs.nixlore.dev>
In-Reply-To: <301145.patch.6ef0689a2d2f@nixpkgs.nixlore.dev>
References: <301145@nixpkgs.nixlore.dev> <301145.patch.6ef0689a2d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301145#discussion_r1550656023
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/ternimal/package.nix b/pkgs/by-name/te/ternimal/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "ternimal";
> +    rev = "e7953b4f80e514899e0920f0e36bb3141b685122";
> +    hash = "sha256-uIxuwRvStvlC/YiolOvWZd45Qg3b86jsZQ000zZMo3M=";
> +  };
> +
> +  nativeBuildInputs = [ rustc ];
> +
> +  buildPhase = ''

this should be split into buildPhase and installPhase, i know may seem like an overkill for something this simple
