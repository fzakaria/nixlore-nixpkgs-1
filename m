From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: add passthru.writeScript
Date: Mon, 05 May 2025 09:07:56 +0000
Message-ID: <404109.rc2073100583@nixpkgs.nixlore.dev>
In-Reply-To: <404109@nixpkgs.nixlore.dev>
References: <404109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404109#discussion_r2073100583
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -434,6 +434,8 @@ let
>          units = import ./systemd-network-units.nix { inherit lib systemdUtils; };
>        };
>      };
> +
> +    writeExeclineScript = pkgs.execline.passthru.writeScript;

This should be put in `pkgs/build-support/trivial-builders`?
