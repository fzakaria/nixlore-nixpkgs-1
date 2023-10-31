From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-chat: init at unstable-2024-06-08
Date: Tue, 31 Oct 2023 17:50:40 +0000
Message-ID: <264578.rc1377975384@nixpkgs.nixlore.dev>
In-Reply-To: <264578@nixpkgs.nixlore.dev>
References: <264578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264578#discussion_r1377975384
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix b/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix
> @@ -0,0 +1,37 @@
> [...]
> +  passthru.scriptName = "main.lua";
> +
> +  meta = with lib; {
> +    description = "mpv script to overlay youtube chat on top of a video using yt-dlp";
> +    homepage = "https://github.com/BanchouBoo/mpv-youtube-chat";
> +    license = licenses.mit;
> +    platforms = yt-dlp.meta.platforms;
> +    maintainers = with maintainers; [ ];

Please set this to yourself
