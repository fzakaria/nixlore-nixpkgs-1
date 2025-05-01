From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 13:35:25 +0000
Message-ID: <374302.rc2070276597@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070276597
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Global Menu for Vala Panel/XFCE/Budgie/Mate";
> +    homepage = "https://gitlab.com/vala-panel-project/vala-panel-appmenu";
> +    license = lib.licenses.lgpl3;
> +    maintainers = with lib.maintainers; [ perchun ];
> +    mainProgram = "vala-panel-appmenu";

There don't seem to be any files in `result/bin`, so this should probably not be set.
