From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: add extra passthru
Date: Sun, 15 Jun 2025 08:58:10 +0000
Message-ID: <412568.rc2147498016@nixpkgs.nixlore.dev>
In-Reply-To: <412568.rc2147496705@nixpkgs.nixlore.dev>
References: <412568@nixpkgs.nixlore.dev> <412568.rc2147496705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412568#discussion_r2147498016
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -299,6 +300,7 @@ let
>  
>          passthru =
>            previousAttrs.passthru or { }
> +          // extraPassthru
>            // basicArgs

I think this is why it was added: https://github.com/NixOS/nixpkgs/commit/63185299f4c8beecac7e204dc20394f38e68a477. Don't know if it's still relevant or not for our current infra.
