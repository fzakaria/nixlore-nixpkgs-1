From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Fri, 31 Jul 2026 16:38:29 +0000
Message-ID: <342372.rc3691932036@nixpkgs.nixlore.dev>
In-Reply-To: <342372.patch.2f1bfe7b6e9e@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.patch.2f1bfe7b6e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r3691932036
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -1,18 +1,176 @@
> [...]
> +              message = lib.mkOption {
> +                type = lib.types.nonEmptyStr;
> +                description = "The contents of the error message that should be shown upon triggering a false assertion";
> +              };
> +            };
> +          };
> +
> +          # This might be replaced when tagged submodules or similar are available,

they should be by now, no?
