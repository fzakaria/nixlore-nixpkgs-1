From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] froide: init at 0-unstable-2024-11-22
Date: Mon, 25 Nov 2024 17:28:40 +0000
Message-ID: <355835.rc1857008187@nixpkgs.nixlore.dev>
In-Reply-To: <355835.r2459084945@nixpkgs.nixlore.dev>
References: <355835@nixpkgs.nixlore.dev> <355835.r2459084945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355835#discussion_r1857008187
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/froide/default.nix b/pkgs/development/python-modules/froide/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +        meta = {
> +          description = "Django friendly finite state machine support";
> +          homepage = "https://github.com/viewflow/django-fsm";
> +          license = lib.licenses.mit;
> +          knownVulnerabilities = [ "Package is marked as discontinued upstream." ];
> +          maintainers = [ lib.maintainers.onny ];
> +        };
> +      };

Not necessary — just add it as another regular Python module and drop it when upstream fixes it
