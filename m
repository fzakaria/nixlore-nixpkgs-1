From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Wed, 17 Apr 2024 22:33:24 +0000
Message-ID: <292472.rc1569620587@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1569592621@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1569592621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1569620587
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
> @@ -0,0 +1,169 @@
> [...]
> +            ipv4.method = "auto";
> +            ipv6.method = "auto";
> +          };
> +        };
> +      };
> +      testScript = ''
> +        start_all()
> +        router.wait_for_unit("network-online.target")

I think it's fixed now. Thank's for the headsup!
