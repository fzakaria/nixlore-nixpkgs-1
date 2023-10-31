From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-chat: init at unstable-2024-06-08
Date: Tue, 31 Oct 2023 17:51:09 +0000
Message-ID: <264578.rc1377976196@nixpkgs.nixlore.dev>
In-Reply-To: <264578@nixpkgs.nixlore.dev>
References: <264578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264578#discussion_r1377976196
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix b/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -D -t $out/share/mpv/scripts main.lua
> +    runHook postInstall
> +  '';
> +
> +  passthru.scriptName = "main.lua";
> +
> +  meta = with lib; {
> +    description = "mpv script to overlay youtube chat on top of a video using yt-dlp";

Desc should start with capital letter
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
