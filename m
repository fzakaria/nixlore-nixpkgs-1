From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] froide: init at 0-unstable-2024-11-22
Date: Mon, 25 Nov 2024 17:33:54 +0000
Message-ID: <355835.rc1857020526@nixpkgs.nixlore.dev>
In-Reply-To: <355835.rc1857007267@nixpkgs.nixlore.dev>
References: <355835@nixpkgs.nixlore.dev> <355835.rc1857007267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355835#discussion_r1857020526
X-GitHub-Login: onny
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

For me I don't want it to use as a standalone application (too much effort to package). I only want to use it as module which is also possible. Using it as a module for this application https://github.com/NixOS/nixpkgs/pull/349750
