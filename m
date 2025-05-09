From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgv: init at 0.0.1
Date: Fri, 09 May 2025 16:37:28 +0000
Message-ID: <396728.rc2082067056@nixpkgs.nixlore.dev>
In-Reply-To: <396728.patch.d7c789aa1836@nixpkgs.nixlore.dev>
References: <396728@nixpkgs.nixlore.dev> <396728.patch.d7c789aa1836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396728#discussion_r2082067056
X-GitHub-Login: nim65s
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

https://github.com/zeqianli/tgv/releases/tag/v0.0.4 is out :)
