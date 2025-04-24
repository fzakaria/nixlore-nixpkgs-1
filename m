From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Thu, 24 Apr 2025 07:27:13 +0000
Message-ID: <396753.rc2057730710@nixpkgs.nixlore.dev>
In-Reply-To: <396753.rc2056949194@nixpkgs.nixlore.dev>
References: <396753@nixpkgs.nixlore.dev> <396753.rc2056949194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396753#discussion_r2057730710
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # Updated postPatch to handle the actual directory structure
> +  postPatch = ''
> +    # Create the proper Python package structure
> +    mkdir -p mkdocs_simple_blog
> +    cp -r template mkdocs_simple_blog/
> +    cp -r *.py mkdocs_simple_blog/
> +    touch mkdocs_simple_blog/__init__.py
> +  '';

done
