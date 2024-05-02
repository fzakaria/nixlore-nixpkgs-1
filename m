From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hieroglyphic: init at 1.0.1
Date: Thu, 02 May 2024 20:41:04 +0000
Message-ID: <307857.rc1588325999@nixpkgs.nixlore.dev>
In-Reply-To: <307857.rc1588323180@nixpkgs.nixlore.dev>
References: <307857@nixpkgs.nixlore.dev> <307857.rc1588323180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307857#discussion_r1588325999
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hieroglyphic/package.nix b/pkgs/by-name/hi/hieroglyphic/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/FineFindus/Hieroglyphic/releases/tag/v${finalAttrs.version}";
> +    description = "A tool based on detexify for finding LaTeX symbols from drawings";
> +    homepage = "https://apps.gnome.org/en/Hieroglyphic/";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "hieroglyphic";
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platfomrs = lib.platforms.linux ++ lib.platforms.darwin;

btw the meta checks can be run locally to catch these without having to wait for borgo:
https://github.com/NixOS/ofborg?tab=readme-ov-file#running-meta-checks-locally
