From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: Add redhawk as a maintainer to Plexamp
Date: Wed, 22 May 2024 17:06:09 +0000
Message-ID: <313732.rc1610360943@nixpkgs.nixlore.dev>
In-Reply-To: <313732.patch.32ec6013473d@nixpkgs.nixlore.dev>
References: <313732@nixpkgs.nixlore.dev> <313732.patch.32ec6013473d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313732#discussion_r1610360943
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -31,7 +32,7 @@ in appimageTools.wrapType2 {
>      homepage = "https://plexamp.com/";
>      changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/53";
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ killercup synthetica ];
> +    maintainers = with maintainers; [ killercup redhawk synthetica ];

We generally put ourselves at the back out of etiquette. Not sure why you put yourself in the middle...
