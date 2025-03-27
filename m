From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.2
Date: Thu, 27 Mar 2025 09:34:20 +0000
Message-ID: <391823.rc2016067412@nixpkgs.nixlore.dev>
In-Reply-To: <391823.rc2016065434@nixpkgs.nixlore.dev>
References: <391823@nixpkgs.nixlore.dev> <391823.rc2016065434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391823#discussion_r2016067412
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = {
> +    description = "Blazing-fast system monitoring for your desktop";
> +    homepage = "https://github.com/Abdenasser/neohtop";
> +    changelog = "https://github.com/Abdenasser/neohtop/releases/tag/v${finalAttrs.version}";
> +    mainProgram = "NeoHtop";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Ah, I now see the comment from @Defelo ... okay, then I am good. :+1:
