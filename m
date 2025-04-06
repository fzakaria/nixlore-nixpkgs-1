From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Sun, 06 Apr 2025 20:21:51 +0000
Message-ID: <396255.rc2030257814@nixpkgs.nixlore.dev>
In-Reply-To: <396255.rc2030243455@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev> <396255.rc2030243455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255#discussion_r2030257814
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pythonOlder,
> +  mkdocs,
> +  pytestCheckHook,
> +  mock,
> +  pillow,
> +  ase,
> +}:
> +buildPythonPackage rec {

Actually, I made a mistake, the finalAttrs pattern is not supported for buildPythonPackage builder.
