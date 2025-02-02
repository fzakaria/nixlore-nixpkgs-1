From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Sun, 02 Feb 2025 21:25:43 +0000
Message-ID: <347792.rc1938583249@nixpkgs.nixlore.dev>
In-Reply-To: <347792.patch.48f87ec946fe@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev> <347792.patch.48f87ec946fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#discussion_r1938583249
X-GitHub-Login: marcin-serwin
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

```suggestion
    mainProgram = "muvm";
```
