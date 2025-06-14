From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 14 Jun 2025 10:04:04 +0000
Message-ID: <403839.rc2146805694@nixpkgs.nixlore.dev>
In-Reply-To: <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2146805694
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -358,12 +358,30 @@ let
> [...]
> +                      specialArgs
> +                      ;
> +                    _class = class;
> +                  }
> +                  // specialArgs
> +                );
> +          in
> +          collected.graph;

This kinda sucks because the expression of this binding already exists in this file.
