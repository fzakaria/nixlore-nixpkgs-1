From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackvoxel: init at 2.5
Date: Mon, 03 Mar 2025 15:26:41 +0000
Message-ID: <386453.rc1977717123@nixpkgs.nixlore.dev>
In-Reply-To: <386453.rc1976756192@nixpkgs.nixlore.dev>
References: <386453@nixpkgs.nixlore.dev> <386453.rc1976756192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386453#discussion_r1977717123
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Sci-Fi game with industry and automation";
> +    homepage = "https://www.blackvoxel.com";
> +    changelog = "https://github.com/Blackvoxel/Blackvoxel/releases/tag/${finalAttrs.version}";
> +    license = with lib.licenses; [ gpl3Plus ];

Done
