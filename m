From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninjabrain-bot: init at 1.5.1
Date: Thu, 17 Oct 2024 13:45:07 +0000
Message-ID: <342187.rc1804818687@nixpkgs.nixlore.dev>
In-Reply-To: <342187.patch.6dd1cec62bf1@nixpkgs.nixlore.dev>
References: <342187@nixpkgs.nixlore.dev> <342187.patch.6dd1cec62bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342187#discussion_r1804818687
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      desktopName = "Ninjabrain Bot";
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Accurate stronghold calculator for Minecraft speedrunning.";
> +    homepage = "https://github.com/Ninjabrain1/Ninjabrain-Bot";
> +    maintainers = with lib.maintainers; [ emilio-barradas ];

missing meta.license
