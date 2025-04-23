From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Wed, 23 Apr 2025 22:30:50 +0000
Message-ID: <396753.rc2056949811@nixpkgs.nixlore.dev>
In-Reply-To: <396753.patch.88fbfdc07605@nixpkgs.nixlore.dev>
References: <396753@nixpkgs.nixlore.dev> <396753.patch.88fbfdc07605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396753#discussion_r2056949811
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "mkdocs-simple-blog";
> +    tag = "v${version}";
> +    hash = "sha256-pzoQb5cBzd7Gt2jbai4cr37i5n30y0lfaukhQETSsjA=";
> +  };
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    mkdocs
> +  ];

Non-blocking nit: this formatting looks a little bit iffy 😄 
Perhaps add some whitespace and make both lists (which are the same length) use similar formatting.
