From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 14 Jun 2025 07:21:26 +0000
Message-ID: <403839.rc2146660961@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134566557@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134566557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2146660961
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -245,24 +245,22 @@ let
> [...]
> +                specialArgs
> +                ;
> +              _class = class;
> +            }
> +            // specialArgs
> +          );
> +
> +      merged = mergeModules prefix (reverseList collected.modules);

> * diminishing the correlation between the order in files and the order in the evaluated configuration makes users wary of relying on that, which is somewhat good for the overall reusability of modules across the ecosystem.

:rofl:
