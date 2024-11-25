From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] froide: init at 0-unstable-2024-11-22
Date: Mon, 25 Nov 2024 17:28:10 +0000
Message-ID: <355835.rc1857007267@nixpkgs.nixlore.dev>
In-Reply-To: <355835.r2459084945@nixpkgs.nixlore.dev>
References: <355835@nixpkgs.nixlore.dev> <355835.r2459084945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355835#discussion_r1857007267
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/froide/default.nix b/pkgs/development/python-modules/froide/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +          maintainers = [ lib.maintainers.onny ];
> +        };
> +      };
> +    };
> +  };
> +
> +in
> +python.pkgs.buildPythonPackage rec {

This is supposed to be used as an application, right? Then it shouldn't be under `development/python-modules` and should be built with `buildPythonApplication`
