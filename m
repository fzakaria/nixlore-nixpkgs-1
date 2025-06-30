From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Mon, 30 Jun 2025 11:43:06 +0000
Message-ID: <420888.rc2174876967@nixpkgs.nixlore.dev>
In-Reply-To: <420888.patch.7dee852c0058@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev> <420888.patch.7dee852c0058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#discussion_r2174876967
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    description = "Bootloader to bridge the Apple (XNU) boot to Linux boot";
> +    homepage = "https://github.com/AsahiLinux/m1n1";
> +    changelog = "https://github.com/AsahiLinux/m1n1/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [
> +      # m1n1, minlzma, musl-libc
> +      mit
> +
> +      # libfdt: dual BSD2 and GPL-2-or-later

We usually don't list licenses of build dependencies here, but only these of the project we're building (which is MIT).
