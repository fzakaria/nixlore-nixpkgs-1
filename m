From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Sat, 03 Aug 2024 14:32:54 +0000
Message-ID: <331173.rc1702793043@nixpkgs.nixlore.dev>
In-Reply-To: <331173.rc1702437329@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev> <331173.rc1702437329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#discussion_r1702793043
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  pythonImportsCheck = [ "grep_ast" ];
> +
> +  meta = {
> +    homepage = "https://github.com/paul-gauthier/grep-ast";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ greg ];
> +    description = "A python interface to the ast-grep tool";

Done
