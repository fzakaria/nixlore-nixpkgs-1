From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 11:44:15 +0000
Message-ID: <413892.rc2160015059@nixpkgs.nixlore.dev>
In-Reply-To: <413892.rc2133079791@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.rc2133079791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2160015059
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -81,8 +139,51 @@ in
> [...]
> +          }
> +          ```
> +
> +          The filter functions have `nix repl` `:doc` documentation.
> +
> +          This can be used for tooling to figure out which tests are relevant, given a set of changed files.
> +        '';
> +        default = { ... }: { };

I'm un-documenting the default because it's niche and un-interesting.
The `description` covers it all.
That also means I won't add an `example` (not that you were suggesting to), as that would be confusing because the definitions and option value are so different.
