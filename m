From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] razer-cli: init at 2.2.1
Date: Tue, 26 Nov 2024 18:10:39 +0000
Message-ID: <348822.rc1859031380@nixpkgs.nixlore.dev>
In-Reply-To: <348822.patch.5ab633dbe618@nixpkgs.nixlore.dev>
References: <348822@nixpkgs.nixlore.dev> <348822.patch.5ab633dbe618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348822#discussion_r1859031380
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/razer-cli/package.nix b/pkgs/by-name/ra/razer-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "e4c9a93f012fea2362e18c3374a38bc77a62d86b";
> +    hash = "sha256-HWEYcYYHQs2uZZtiK+BaKU2yc90dJ+FEbR+ohq0Wkpw=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python3.pkgs.openrazer
> +    xrdb
> +  ];

If these are supposed to be dependencies, then Python dependencies go into `dependencies`, and non-Python ones go under `buildInputs`
