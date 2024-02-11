From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/ca: enable support for compatibility bundles
Date: Sun, 11 Feb 2024 15:07:48 +0000
Message-ID: <286857.rc1485611860@nixpkgs.nixlore.dev>
In-Reply-To: <286857.patch.19159a234916@nixpkgs.nixlore.dev>
References: <286857@nixpkgs.nixlore.dev> <286857.patch.19159a234916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286857#discussion_r1485611860
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -23,6 +24,17 @@ in
>        internal = true;
>      };
>  
> +    security.pki.enableCompatibleBundle = mkEnableOption ''usage of a compatibility bundle.

Maybe `useCompatibilityBundle` instead?
