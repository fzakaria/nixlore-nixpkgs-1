From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huion-switcher: init at 0.5.0
Date: Sun, 13 Apr 2025 04:15:51 +0000
Message-ID: <397629.rc2040887995@nixpkgs.nixlore.dev>
In-Reply-To: <397629.rc2040742863@nixpkgs.nixlore.dev>
References: <397629@nixpkgs.nixlore.dev> <397629.rc2040742863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397629#discussion_r2040887995
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huion-switcher/package.nix b/pkgs/by-name/hu/huion-switcher/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    changelog = "https://github.com/whot/huion-switcher/releases/tag/${version}";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "huion-switcher";
> +    maintainers = with lib.maintainers; [ dramforever ];
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

fixed
