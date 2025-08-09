From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgv: init at 0.0.1
Date: Sat, 09 Aug 2025 13:48:05 +0000
Message-ID: <396728.rc2264717001@nixpkgs.nixlore.dev>
In-Reply-To: <396728.rc2082067056@nixpkgs.nixlore.dev>
References: <396728@nixpkgs.nixlore.dev> <396728.rc2082067056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396728#discussion_r2264717001
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgv/package.nix b/pkgs/by-name/tg/tgv/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tgv";
> +  version = "0.0.1";

> I was thinking if the package be built or just use the binary provided there.

@idlip If tgv is going to be packaged at all in nixpkgs, it's definitely worth having the latest version available. If you feel strongly that it's not worth having a tgv package at all, I would recommend just closing this PR and providing that rationale. Either way, thanks for the interest in packaging it!
