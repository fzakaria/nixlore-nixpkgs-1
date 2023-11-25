From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 08:25:17 +0000
Message-ID: <269551.rc1404800288@nixpkgs.nixlore.dev>
In-Reply-To: <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404800288
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,75 @@
> [...]
> +  message = ''
> +    You seem to be trying to run a dynamically linked executable that
> +    wasn't made for NixOS. This is possible, but not without extra steps,
> +    because NixOS, by design, does not have a global library path.
> +
> +    There are several solutions available:
> +
> +    1. If the program is packaged in nixpkgs, use that version.

May want to point to search.nixos.org here.
