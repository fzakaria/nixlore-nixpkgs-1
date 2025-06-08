From: "ToborWinner" <ToborWinner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 11:48:30 +0000
Message-ID: <403839.rc2134650709@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134566557@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134566557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134650709
X-GitHub-Login: ToborWinner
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

I didn't look into it at all, but could it be to display error messages related to the user configuration sooner or something of the sort?
