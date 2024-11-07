From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.terminaltables3: init at 4.0.0
Date: Thu, 07 Nov 2024 16:20:41 +0000
Message-ID: <353928.rc1832974423@nixpkgs.nixlore.dev>
In-Reply-To: <353928.rc1832950821@nixpkgs.nixlore.dev>
References: <353928@nixpkgs.nixlore.dev> <353928.rc1832950821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353928#discussion_r1832974423
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  poetry-core,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "terminaltables3";
> +  version = "4.0.0";
> +  pyproject = true;

Not needed. Oldest Python in nixpkgs is 3.9
