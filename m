From: "Henriquelay" <Henriquelay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio_achievement_enabler_linux: init at 1.3
Date: Wed, 20 Nov 2024 19:43:27 +0000
Message-ID: <357431.rc1850886519@nixpkgs.nixlore.dev>
In-Reply-To: <357431.rc1850356039@nixpkgs.nixlore.dev>
References: <357431@nixpkgs.nixlore.dev> <357431.rc1850356039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357431#discussion_r1850886519
X-GitHub-Login: Henriquelay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio_achievement_enabler/default.nix b/pkgs/by-name/fa/factorio_achievement_enabler/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = with lib; {
> +    description = "Factorio Achievement Enabler for Linux
> +
> +With this you can get steam achievements while playing the game with mods.";
> +    homepage = "https://github.com/UnlegitSenpaii/FAE_Linux/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [henriquelay];
> +    platforms = ["x86_64-linux"];

It makes no real sense to support ARM: Factorio is game that does not support ARM and [we won't see support for it anytime soon](https://forums.factorio.com/viewtopic.php?p=624969#p624969). Even if FAE_Linux supports ARM, it would be of limited use since it does not patch an ARM binary.
