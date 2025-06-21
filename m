From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-desktop-viewer: 0.1.4 -> 0.2.2
Date: Sat, 21 Jun 2025 00:57:18 +0000
Message-ID: <418195.rc2159800170@nixpkgs.nixlore.dev>
In-Reply-To: <418195.patch.a4e1c973d76f@nixpkgs.nixlore.dev>
References: <418195@nixpkgs.nixlore.dev> <418195.patch.a4e1c973d76f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418195#discussion_r2159800170
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
> @@ -3,48 +3,48 @@
> [...]
>  
>    meta = {
> -    changelog = "https://github.com/CtrlSpice/otel-desktop-viewer/releases/tag/v${version}";
> +    changelog = "https://github.com/CtrlSpice/otel-desktop-viewer/releases/tag/v${finalAttrs.version}";
>      description = "Receive & visualize OpenTelemtry traces locally within one CLI tool";
>      homepage = "https://github.com/CtrlSpice/otel-desktop-viewer";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ gaelreyrol ];

you probably should add yourself to the maintainers list given you care about it. honestly while you're at it, can you add me? I also care about this package :)
