From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.wireguard: handleTest -> runTest
Date: Sun, 20 Jul 2025 12:20:38 +0000
Message-ID: <424856.rc2217788145@nixpkgs.nixlore.dev>
In-Reply-To: <424856.rc2216426988@nixpkgs.nixlore.dev>
References: <424856@nixpkgs.nixlore.dev> <424856.rc2216426988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424856#discussion_r2217788145
X-GitHub-Login: Prince213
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

Sorry about that.  I'll bear this in mind.
