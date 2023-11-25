From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 09:36:15 +0000
Message-ID: <269551.rc1404820327@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404811873@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404811873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404820327
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +let
> +  inherit (lib) last splitString mkOption types mdDoc mkIf optionals;
> +
> +  message = ''
> +    You seem to be trying to run a dynamically linked executable that
> +    wasn't made for NixOS. This is possible, but not without extra steps,
> +    because NixOS, by design, does not have a global library path.

Yeah, it could get really spammy in some cases. Though, how common would that be?

I do think having actual solutions at least summarized in the output is pretty valuable, though the details of point 2 are definitely better left online.
