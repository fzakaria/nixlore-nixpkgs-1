From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pihole-web: 6.1 -> 6.2.1
Date: Wed, 04 Jun 2025 19:27:28 +0000
Message-ID: <414019.rc2127290218@nixpkgs.nixlore.dev>
In-Reply-To: <414019.patch.6e5e3625c46a@nixpkgs.nixlore.dev>
References: <414019@nixpkgs.nixlore.dev> <414019.patch.6e5e3625c46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414019#discussion_r2127290218
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole-web/package.nix b/pkgs/by-name/pi/pihole-web/package.nix
> @@ -10,13 +10,13 @@
> [...]
>      owner = "pi-hole";
>      repo = "web";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-+h4cPDsTAKR8MM+Za0mp2nOX1cHW8LRlFmLqvrBHfbs=";
> +    hash = "sha256-pfKWOb+DJSRy9r2igx8voRpAPHKshVqYMoxOwoBWZLA=";
>    };
>  
>    propagatedBuildInputs = [

Why are they propagated?
