From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.network: first/last and next addresses in a network
Date: Sun, 07 Jul 2024 19:21:17 +0000
Message-ID: <322004.rc1667749735@nixpkgs.nixlore.dev>
In-Reply-To: <322004.rc1667695335@nixpkgs.nixlore.dev>
References: <322004@nixpkgs.nixlore.dev> <322004.rc1667695335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322004#discussion_r1667749735
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      }
> +      ```
> +
> +      # Arguments
> +
> +      - [addr] An IPv6 address with optional prefix length.
> +    */
> +    fromString =

Hmm, can you explain roughly how you want to use the library? From my point of view, I expect something like `fromString <addr>` and then the user takes whatever data they need from the returned attr set.
