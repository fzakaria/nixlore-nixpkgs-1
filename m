From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytr: 0.3.1 -> 0.4.1; python312Packages.hatch-babel: init at 0.1.2
Date: Mon, 03 Mar 2025 17:37:27 +0000
Message-ID: <384298.rc1977916530@nixpkgs.nixlore.dev>
In-Reply-To: <384298.patch.1fcc0d977272@nixpkgs.nixlore.dev>
References: <384298@nixpkgs.nixlore.dev> <384298.patch.1fcc0d977272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384298#discussion_r1977916530
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-babel/default.nix b/pkgs/development/python-modules/hatch-babel/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  dependencies = [
> +    babel
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "hatch_babel" ];
> +
> +  meta = {

`maintainers` missing
