From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.11] pyp: 1.1.0 -> 1.2.0
Date: Sat, 23 Mar 2024 02:59:23 +0000
Message-ID: <297597.rc1536547118@nixpkgs.nixlore.dev>
In-Reply-To: <297597.rc1536011454@nixpkgs.nixlore.dev>
References: <297597@nixpkgs.nixlore.dev> <297597.rc1536011454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297597#discussion_r1536547118
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
> @@ -1,51 +1,60 @@
> [...]
> +      repo = "pyp";
> +      rev = "refs/tags/v${finalAttrs.version}";
> +      hash = "sha256-hnEgqWOIVj2ugOhd2aS9IulfkVnrlkhwOtrgH4qQqO8=";
> +    };
> +
> +    pyproject = true;
> +
> +    build-system = with pythonPackages; [

No. https://github.com/NixOS/nixpkgs/pull/271597
Sorry for bothering you.
