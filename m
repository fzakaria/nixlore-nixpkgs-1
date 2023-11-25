From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 4.4.2 -> 5
Date: Sat, 25 Nov 2023 15:56:57 +0000
Message-ID: <269852.rc1405148909@nixpkgs.nixlore.dev>
In-Reply-To: <269852.rc1405143005@nixpkgs.nixlore.dev>
References: <269852@nixpkgs.nixlore.dev> <269852.rc1405143005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269852#discussion_r1405148909
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
> @@ -1,102 +1,84 @@
> [...]
> -  };
> -
>    meta = with lib; {
>      description = "Matrix group messaging app";
>      homepage = "https://gitlab.gnome.org/GNOME/fractal";
> -    license = licenses.gpl3;
> -    maintainers = teams.gnome.members ++ (with maintainers; [ dtzWill ]);
> -    platforms = platforms.unix;

Looks like you got what I meant.
