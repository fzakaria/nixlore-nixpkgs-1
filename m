From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Mon, 07 Apr 2025 13:44:33 +0000
Message-ID: <396753.rc2031278967@nixpkgs.nixlore.dev>
In-Reply-To: <396753.rc2031223789@nixpkgs.nixlore.dev>
References: <396753@nixpkgs.nixlore.dev> <396753.rc2031223789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396753#discussion_r2031278967
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-pzoQb5cBzd7Gt2jbai4cr37i5n30y0lfaukhQETSsjA=";
> +  };
> +  build-system = [ mkdocs ];
> +  dependencies = [
> +    setuptools
> +    mkdocs
> +  ];

done
