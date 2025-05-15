From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cataclysm-bn-git: init at 551c7279dafe1d283c3ef2779cb335b855e6bc59
Date: Thu, 15 May 2025 06:47:59 +0000
Message-ID: <350460.rc2090408395@nixpkgs.nixlore.dev>
In-Reply-To: <350460.patch.0ca204e91579@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev> <350460.patch.0ca204e91579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460#discussion_r2090408395
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
> @@ -0,0 +1,63 @@
> [...]
> +        and deadlier, and against the others like yourself, who want what you
> +        have.
> +
> +        Find a way to stop the Cataclysm ... or become one of its strongest
> +        monsters.
> +      '';
> +      homepage = "https://cataclysmbn.org/";
> +      maintainers = with lib.maintainers; common.meta.maintainers ++ [ caryoscelus ];

You need to add yourself to `maintainers/maintainer-list.nix` :)
