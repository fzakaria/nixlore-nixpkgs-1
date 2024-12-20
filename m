From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Fri, 20 Dec 2024 17:50:14 +0000
Message-ID: <341663.rc1894224847@nixpkgs.nixlore.dev>
In-Reply-To: <341663.patch.0240773f490a@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev> <341663.patch.0240773f490a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#discussion_r1894224847
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -204,6 +214,22 @@ let
> [...]
> +          Jmin = 10;
> +          Jmax = 42;
> +          S1 = 60;
> +          S2 = 90;
> +          H4 = 12345;
> +        };
> +        description = ''
> +          Extra options to add. Can be used to add AmneziaWG-specific options.

```suggestion
          Extra options to append to the interface section. Can be used 
          to define AmneziaWG-specific options.
```
