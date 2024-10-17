From: "emiliobarradas" <emiliobarradas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninjabrain-bot: init at 1.5.1
Date: Thu, 17 Oct 2024 22:52:06 +0000
Message-ID: <342187.rc1805544059@nixpkgs.nixlore.dev>
In-Reply-To: <342187.rc1804818687@nixpkgs.nixlore.dev>
References: <342187@nixpkgs.nixlore.dev> <342187.rc1804818687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342187#discussion_r1805544059
X-GitHub-Login: emiliobarradas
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

Hey, from looking at Ninjabrainbot's repository, it seems like it doesn't have a license. Does this mean I should set `meta.license` to `unfree`?
