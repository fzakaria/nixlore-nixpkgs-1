From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 12:28:12 +0000
Message-ID: <417756.rc2154473333@nixpkgs.nixlore.dev>
In-Reply-To: <417756.rc2154456645@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev> <417756.rc2154456645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#discussion_r2154473333
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nero-umu/package.nix b/pkgs/by-name/ne/nero-umu/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  preFixup = ''
> +    qtWrapperArgs+=(
> +      --prefix PATH : $out/bin:${
> +        lib.makeBinPath [
> +          icoextract
> +          icoutils
> +          winetricks

Added curl
