From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sun, 15 Dec 2024 13:20:58 +0000
Message-ID: <365142.rc1885702927@nixpkgs.nixlore.dev>
In-Reply-To: <365142.patch.90267ec8ee7b@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev> <365142.patch.90267ec8ee7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885702927
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [
> +      aleksana
> +      morxemplum
> +    ];
> +    mainProgram = "mcpelauncher-client";
> +    platforms = lib.platforms.unix;
> +    badPlatforms = lib.platforms.darwin;

Should probably also include the explanation as to why Darwin is marked broken here, like in the PR description
