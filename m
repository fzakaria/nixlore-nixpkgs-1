From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: hardcode pname values
Date: Tue, 03 Jun 2025 17:18:27 +0000
Message-ID: <413658.rc2124471219@nixpkgs.nixlore.dev>
In-Reply-To: <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
References: <413658@nixpkgs.nixlore.dev> <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413658#discussion_r2124471219
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
> @@ -67,9 +67,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        ];
>  
>        runtimeEnv = {
> -        PNAME = finalAttrs.pname;
> +        PNAME = "fishnet";

I wrote this and podman-desktop updater. Could you reply for  https://github.com/NixOS/nixpkgs/pull/413359#discussion_r2124378555?
