From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 14:01:31 +0000
Message-ID: <386013.rc1976425713@nixpkgs.nixlore.dev>
In-Reply-To: <386013.rc1976418626@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.rc1976418626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976425713
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -0,0 +1,283 @@
> [...]
> +              '';
> +              default = false;
> +            };
> +          };
> +        };
> +      };
> +
> +      extraPythonPackages = lib.mkOption {

We discussed about this too, the previous pr introduced it. We will remove it.
