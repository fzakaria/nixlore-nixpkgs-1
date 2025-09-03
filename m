From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: hardcode pname values
Date: Wed, 03 Sep 2025 14:47:23 +0000
Message-ID: <413658.rc2319229605@nixpkgs.nixlore.dev>
In-Reply-To: <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
References: <413658@nixpkgs.nixlore.dev> <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413658#discussion_r2319229605
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
> @@ -51,12 +51,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +  versionCheckProgram = "${placeholder "out"}/bin/fishnet";
>    versionCheckProgramArg = "--version";
>  
>    passthru = {
>      updateScript = lib.getExe (writeShellApplication {
> -      name = "update-${finalAttrs.pname}";
> +      name = "update-fishnet";

Could you reply for https://github.com/NixOS/nixpkgs/pull/413658#discussion_r2124471219?

I think this change does not help us.
