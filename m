From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgv: init at 0.0.1
Date: Mon, 12 May 2025 11:34:41 +0000
Message-ID: <396728.rc2084479905@nixpkgs.nixlore.dev>
In-Reply-To: <396728.rc2082067056@nixpkgs.nixlore.dev>
References: <396728@nixpkgs.nixlore.dev> <396728.rc2082067056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396728#discussion_r2084479905
X-GitHub-Login: idlip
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

Hi. Thank you for letting me know. Now latest 0.0.5 is out.

I was thinking if the package be built or just use the binary provided there.
Thats why I did not bother to update. AFAIK the binary works OOTH as intended
