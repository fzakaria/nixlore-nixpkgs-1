From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 15:54:45 +0000
Message-ID: <403839.rc2134750581@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134566557@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134566557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134750581
X-GitHub-Login: roberth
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

Not sure if I've already done this (and if so, it may have been somewhat of a dead end), but I think the only way is to dig through the `git blame`s and you may have to ask the author.

Regardless, this is just moved code, so it's mostly off-topic. We could continue this thread in an issue if someone wants to lead it.
