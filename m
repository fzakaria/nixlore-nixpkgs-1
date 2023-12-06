From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Wed, 06 Dec 2023 20:28:50 +0000
Message-ID: <272534.rc1417942767@nixpkgs.nixlore.dev>
In-Reply-To: <272534.patch.8ba76f8dd460@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev> <272534.patch.8ba76f8dd460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#discussion_r1417942767
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -72,15 +74,75 @@ in {
> [...]
> +          '';
> +        };
> +      };
>      };
>    };
>  
>    imports = [
> -    (lib.mkRemovedOptionModule ["services" "pipewire" "config"] ''

Are we api-compatible with the old options? I guess we could do without as this won't go into effect before the next release :)
