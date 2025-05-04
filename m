From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluebubbles: init at 1.15.4
Date: Sun, 04 May 2025 22:01:25 +0000
Message-ID: <404147.rc2072724418@nixpkgs.nixlore.dev>
In-Reply-To: <404147.rc2072714950@nixpkgs.nixlore.dev>
References: <404147@nixpkgs.nixlore.dev> <404147.rc2072714950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404147#discussion_r2072724418
X-GitHub-Login: zacharyweiss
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

Ope, apologies, must've read that comment before my coffee kicked in. I see it now in the tarball they distribute. Looking to see if there's a nice way to retrieve, or if it needs to remain hardcoded here.
