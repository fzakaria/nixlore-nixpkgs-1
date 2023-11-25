From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 09:16:28 +0000
Message-ID: <269551.rc1404814785@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404811873@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404811873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404814785
X-GitHub-Login: Mic92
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

@Atemu fhs binary is a bit too much NixOS lingo, I think i.e. you won't find any information about what this is online. People getting started with NixOS might have a better understanding what a dynamically linked executable is.
