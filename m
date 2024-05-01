From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.manga-reader: init at unstable-2024-03-17
Date: Wed, 01 May 2024 10:52:00 +0000
Message-ID: <298932.rc1586170159@nixpkgs.nixlore.dev>
In-Reply-To: <298932.patch.82f4bbd46fec@nixpkgs.nixlore.dev>
References: <298932@nixpkgs.nixlore.dev> <298932.patch.82f4bbd46fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298932#discussion_r1586170159
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/manga-reader.nix b/pkgs/applications/video/mpv/scripts/manga-reader.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "mpv-manga-reader";
> +    rev = "6b65d98be7d20c8e272a4caa6c5018ed3a8bb2b3";
> +    hash = "sha256-54n513lpn1KCErXJHqL+GKdDE1P52LolS6xDott/epY=";
> +  };
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Manga reading script for mpv ";

there's some extra whitespace left
```suggestion
    description = "Manga reading script for mpv";
```
