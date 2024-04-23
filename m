From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adbtuifm: init at 0.5.8
Date: Tue, 23 Apr 2024 04:25:05 +0000
Message-ID: <305495.rc1575622180@nixpkgs.nixlore.dev>
In-Reply-To: <305495.rc1575420213@nixpkgs.nixlore.dev>
References: <305495@nixpkgs.nixlore.dev> <305495.rc1575420213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305495#discussion_r1575622180
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adbtuifm/package.nix b/pkgs/by-name/ad/adbtuifm/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "darkhz";
> +    repo = "adbtuifm";
> +    rev = "v${version}";
> +    hash = "sha256-TK93O9XwMrsrQT3EG0969HYMtYkK0a4PzG9FSTqHxAY=";
> +  };
> +  vendorHash = "sha256-voVoowjM90OGWXF4REEevO8XEzT7azRYiDay4bnGBks=";
> +  buildInputs = [
> +    android-tools

Actually, after inspecting the [adb.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/adb.nix) module I came to realize that it's better if the user manually installs adb since it needs proper configuration to work
