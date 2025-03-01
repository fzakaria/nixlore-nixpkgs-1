From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jinjax: init at 0.48
Date: Sat, 01 Mar 2025 22:59:47 +0000
Message-ID: <384432.rc1976504956@nixpkgs.nixlore.dev>
In-Reply-To: <384432.rc1976485005@nixpkgs.nixlore.dev>
References: <384432@nixpkgs.nixlore.dev> <384432.rc1976485005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384432#discussion_r1976504956
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinjax/default.nix b/pkgs/development/python-modules/jinjax/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [
> +    jinja2
> +    markupsafe
> +  ];
> +
> +  pythonImportsCheck = [ "jinjax" ];
> +

Sorry, missed it. Thanks for anticipating this question.
Have you tried deleting the `__pycache__` and `.pyc` files?
