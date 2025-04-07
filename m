From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Mon, 07 Apr 2025 12:18:39 +0000
Message-ID: <396753.rc2031119552@nixpkgs.nixlore.dev>
In-Reply-To: <396753.rc2030760537@nixpkgs.nixlore.dev>
References: <396753@nixpkgs.nixlore.dev> <396753.rc2030760537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396753#discussion_r2031119552
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      mv mkdocs-simple-blog mkdocs_simple_blog
> +    fi
> +
> +    # Create an __init__.py if it doesn't exist
> +    if [ ! -f "mkdocs_simple_blog/__init__.py" ]; then
> +      touch mkdocs_simple_blog/__init__.py
> +    fi
> +  '';

I don't really know how to deal with it. So I know that the pack is building in the form in which I submitted it.It doesn't build in your form.
