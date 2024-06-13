From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Thu, 13 Jun 2024 14:35:52 +0000
Message-ID: <319535.rc1638333713@nixpkgs.nixlore.dev>
In-Reply-To: <319535.rc1638317958@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.rc1638317958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1638333713
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -18,7 +18,7 @@
>  
>  ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
>  
> -- `gnome.nautilus` was renamed to `nautilus` and is now expected to be managed through [](#opt-programs.nautilus.enable) NixOS option.
> +- `gnome.nautilus` was renamed to `nautilus` and is now expected to be managed through [](#opt-programs.nautilus.enable) NixOS option. Additionally, binary Nautilus extensions will no longer be picked up from [](#opt-environment.systemPackages), they need to be installed through [](#opt-programs.nautilus.extensions). (This does not apply to `nautilus-python` scripts, which should be installed through as before.)

> Just that no change is necessary.

If there were no instructions before how to install python extensions for nautilus, it is a bit inconsistent to write this...
