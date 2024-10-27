From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytdl-sub: init at 2024.10.26
Date: Sun, 27 Oct 2024 10:19:06 +0000
Message-ID: <351514.rc1818035356@nixpkgs.nixlore.dev>
In-Reply-To: <351514.patch.438a62e1beae@nixpkgs.nixlore.dev>
References: <351514@nixpkgs.nixlore.dev> <351514.patch.438a62e1beae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351514#discussion_r1818035356
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  makeWrapperArgs = [
> +    "--set YTDL_SUB_FFMPEG_PATH ${lib.getExe' ffmpeg "ffmpeg"}"
> +    "--set YTDL_SUB_FFPROBE_PATH ${lib.getExe' ffmpeg "ffprobe"}"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/jmbannon/ytdl-sub";
> +    description = "Lightweight tool to automate downloading and metadata generation with yt-dlp ";

```suggestion
    description = "Lightweight tool to automate downloading and metadata generation with yt-dlp";
```
