From: "caryoscelus" <caryoscelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cataclysm-bn-git: init at 551c7279dafe1d283c3ef2779cb335b855e6bc59
Date: Sat, 17 May 2025 12:42:46 +0000
Message-ID: <350460.rc2094113751@nixpkgs.nixlore.dev>
In-Reply-To: <350460.rc2090410094@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev> <350460.rc2090410094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460#discussion_r2094113751
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/bn-git.nix b/pkgs/games/cataclysm-dda/bn-git.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  common = callPackage ./common.nix {
> +    inherit tiles debug useXdgDir desktopFilePath;
> +  };
> +
> +  self = common.overrideAttrs (common: rec {
> +    pname = "cataclysm-bn-git";
> +    inherit version;

fixed
