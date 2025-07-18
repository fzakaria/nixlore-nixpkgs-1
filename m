From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.wireguard: handleTest -> runTest
Date: Fri, 18 Jul 2025 16:16:08 +0000
Message-ID: <424856.rc2216426988@nixpkgs.nixlore.dev>
In-Reply-To: <424856.patch.ef29596a75e1@nixpkgs.nixlore.dev>
References: <424856@nixpkgs.nixlore.dev> <424856.patch.ef29596a75e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424856#discussion_r2216426988
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wireguard/wg-quick.nix b/nixos/tests/wireguard/wg-quick.nix
> @@ -1,107 +1,102 @@
> [...]
> +        };
>        };
> +    };
> +
> +    peer1 = peer {
> +      ip4 = "192.168.0.2";
> +      ip6 = "fd00::2";
> +      extraConfig = {

For the future, zero rebuilds or not, please refrain from doing these sorts of refactorings within a single commit, that makes reviewing (even with disabled whitespace diff) pretty annoying.
