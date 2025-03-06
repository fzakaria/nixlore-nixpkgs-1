From: "evlli" <evlli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: add enableTPM2 option and tpm2-tss library
Date: Thu, 06 Mar 2025 16:52:14 +0000
Message-ID: <387637.rc1983726058@nixpkgs.nixlore.dev>
In-Reply-To: <387637.patch.672199a31195@nixpkgs.nixlore.dev>
References: <387637@nixpkgs.nixlore.dev> <387637.patch.672199a31195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387637#discussion_r1983726058
X-GitHub-Login: evlli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strongswan/package.nix b/pkgs/by-name/st/strongswan/package.nix
> @@ -5,6 +5,7 @@
>  , systemd, pam
>  , curl
>  , enableTNC            ? false, trousers, sqlite, libxml2
> +, enableTPM2           ? true, tpm2-tss

Unsure if we should enable this by default;
For sake of hardening I would reduce secret providing plugins to user selected.
