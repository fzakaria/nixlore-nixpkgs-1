From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytdl-sub: init at 2024.10.26
Date: Sun, 27 Oct 2024 10:05:29 +0000
Message-ID: <351514.rc1818028861@nixpkgs.nixlore.dev>
In-Reply-To: <351514.rc1818025822@nixpkgs.nixlore.dev>
References: <351514@nixpkgs.nixlore.dev> <351514.rc1818025822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351514#discussion_r1818028861
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    homepage = "https://github.com/jmbannon/ytdl-sub";
> +    description = "Lightweight tool to automate downloading and metadata generation with yt-dlp ";
> +    longDescription = ''
> +      ytdl-sub is a command-line tool that downloads media via yt-dlp and prepares it for your favorite media player, including Kodi, Jellyfin, Plex, Emby, and modern music players. No additional plugins or external scrapers are needed.
> +    '';
> +    changelog = "https://github.com/jmbannon/ytdl-sub/releases/tag/${version}";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [

thank you!
