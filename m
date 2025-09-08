From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dness: init at 0.5.7
Date: Mon, 08 Sep 2025 16:43:36 +0000
Message-ID: <411007.rc2330795220@nixpkgs.nixlore.dev>
In-Reply-To: <411007.rc2283681110@nixpkgs.nixlore.dev>
References: <411007@nixpkgs.nixlore.dev> <411007.rc2283681110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411007#discussion_r2330795220
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dness/package.nix b/pkgs/by-name/dn/dness/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  openssl,
> +  pkg-config,
> +  rustPlatform,
> +  ...
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  name = "dness";
> +  version = "0.5.7";

This is done, but GitHub isn't marking the section as outdated.
