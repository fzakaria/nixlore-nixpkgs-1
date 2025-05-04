From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluebubbles: init at 1.15.4
Date: Sun, 04 May 2025 21:52:50 +0000
Message-ID: <404147.rc2072722842@nixpkgs.nixlore.dev>
In-Reply-To: <404147.rc2072714950@nixpkgs.nixlore.dev>
References: <404147@nixpkgs.nixlore.dev> <404147.rc2072714950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404147#discussion_r2072722842
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libayatana-appindicator
> +    jdk
> +    mpv
> +  ];
> +
> +  preBuild = ''
> +    # replace with custom .env
> +    echo 'TENOR_API_KEY=AIzaSyAQwUlgo8sF5FBuIiampkfzaGgVPMglcGk' > .env

It comes from the official binary, according to this comment from @emaryn: https://github.com/NixOS/nixpkgs/pull/403810#issuecomment-2849291454.

@zacharyweiss could you please add a comment in the derivation explaining this?
