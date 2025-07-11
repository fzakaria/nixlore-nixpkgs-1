From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roblox-studio: init at 0.681.0.6810806
Date: Fri, 11 Jul 2025 02:27:43 +0000
Message-ID: <424118.rc2199341945@nixpkgs.nixlore.dev>
In-Reply-To: <424118.rc2199113055@nixpkgs.nixlore.dev>
References: <424118@nixpkgs.nixlore.dev> <424118.rc2199113055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424118#discussion_r2199341945
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roblox-studio/package.nix b/pkgs/by-name/ro/roblox-studio/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = {
> +    description = "Game engine of the Roblox platform";
> +    homepage = "https://create.roblox.com/docs/studio";
> +    downloadPage = "https://www.roblox.com/download/studio";
> +    license = lib.licenses.unfreeRedistributable;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ valentinegb ];
> +    # I believe x86_64 is supported, but I couldn't discover the src url for it.

Thanks!
