From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.omnom: test snapshot workflow
Date: Tue, 01 Jul 2025 06:42:48 +0000
Message-ID: <420506.rc2176559863@nixpkgs.nixlore.dev>
In-Reply-To: <420506.rc2174386566@nixpkgs.nixlore.dev>
References: <420506@nixpkgs.nixlore.dev> <420506.rc2174386566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420506#discussion_r2176559863
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -26,17 +31,116 @@ in
>              server.address = "0.0.0.0:${toString servicePort}";
>            };
>          };
> +
> +        environment.systemPackages =
> +          let
> +            # https://addons.mozilla.org/en-US/firefox/addon/omnom/
> +            addon = pkgs.fetchurl {

https://github.com/NixOS/nixpkgs/pull/421398
