From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiddify-app: init at 2.5.7-unstable-2024-10-30
Date: Wed, 30 Oct 2024 06:12:45 +0000
Message-ID: <352012.rc1821944366@nixpkgs.nixlore.dev>
In-Reply-To: <352012.patch.03cb16eb2ea1@nixpkgs.nixlore.dev>
References: <352012@nixpkgs.nixlore.dev> <352012.patch.03cb16eb2ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352012#discussion_r1821944366
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    owner = "hiddify";
> +    repo = "hiddify-app";
> +    rev = "0144cddf670df11d1586a0dc76483f4c4f5b4230";
> +    hash = "sha256-bjZkc0H0409YxM6AGrhm6gPaKNj/9SiVs0AUPoLJX+o=";
> +    fetchSubmodules = true;
> +  };
> +  libcore = buildGoModule rec {
> +    inherit pname version src;

miss meta. Any internal package should have meta especially license. hydra will refuse to build it if we don't have one.
