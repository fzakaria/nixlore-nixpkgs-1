From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Fri, 14 Jun 2024 08:10:12 +0000
Message-ID: <319535.rc1639447135@nixpkgs.nixlore.dev>
In-Reply-To: <319535.rc1638317958@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.rc1638317958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1639447135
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

It is as if you are saying that all of the documentation that I added in https://github.com/NixOS/nixpkgs/pull/240780 is trivially inferred from reading the upstream instructions, and or simply using `environment.systemPackages`.. Did I understand you correctly?
