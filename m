From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-desktop-viewer: 0.1.4 -> 0.2.2
Date: Sat, 21 Jun 2025 00:53:50 +0000
Message-ID: <418195.rc2159797655@nixpkgs.nixlore.dev>
In-Reply-To: <418195.patch.a4e1c973d76f@nixpkgs.nixlore.dev>
References: <418195@nixpkgs.nixlore.dev> <418195.patch.a4e1c973d76f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418195#discussion_r2159797655
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
> @@ -3,48 +3,48 @@
> [...]
> +  apple-sdk,
> +  versionCheckHook,
> +  nix-update-script,
> +  ...
>  }:
>  
> -buildGoModule rec {
> +buildGoModule (finalAttrs: {

owo I didn't know these took finalAttrs, sick!
