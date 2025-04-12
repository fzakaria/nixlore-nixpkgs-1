From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huion-switcher: init at 0.5.0
Date: Sat, 12 Apr 2025 21:21:07 +0000
Message-ID: <397629.rc2040742863@nixpkgs.nixlore.dev>
In-Reply-To: <397629.patch.3ba38446e7be@nixpkgs.nixlore.dev>
References: <397629@nixpkgs.nixlore.dev> <397629.patch.3ba38446e7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397629#discussion_r2040742863
X-GitHub-Login: 0xda157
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

nit: generally passthru should go before meta
