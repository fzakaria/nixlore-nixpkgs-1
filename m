From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Mon, 03 Feb 2025 05:39:46 +0000
Message-ID: <347792.rc1938806060@nixpkgs.nixlore.dev>
In-Reply-To: <347792.rc1938583249@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev> <347792.rc1938583249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#discussion_r1938806060
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  meta = {
> +    description = "Run programs from your system in a microVM";
> +    homepage = "https://github.com/AsahiLinux/muvm";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ RossComputerGuy ];
> +    platforms = libkrun.meta.platforms;
> +    mainProgram = "krun";

Done
