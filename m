From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 00:55:25 +0000
Message-ID: <265358.rc1382305423@nixpkgs.nixlore.dev>
In-Reply-To: <265358.patch.2744db60040b@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev> <265358.patch.2744db60040b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#discussion_r1382305423
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -45,7 +45,9 @@ in {
>      enableRealtime = mkEnableOption (lib.mdDoc ''
>        add CAP_SYS_NICE capability on `sway` binary for realtime scheduling
>        privileges. This may improve latency and reduce stuttering, specially in
> -      high load scenarios'') // { default = true; };
> +      high load scenarios.
> +      May not work.

What does it mean it may not work? It works, just with caveats.
