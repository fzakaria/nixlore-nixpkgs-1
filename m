From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.eisa01.simplebookmark: init at 0-unstable-2023-09-22
Date: Sun, 27 Apr 2025 14:50:01 +0000
Message-ID: <402041.rc2062648197@nixpkgs.nixlore.dev>
In-Reply-To: <402041.patch.ffc96e2f2df0@nixpkgs.nixlore.dev>
References: <402041@nixpkgs.nixlore.dev> <402041.patch.ffc96e2f2df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402041#discussion_r2062648197
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
> @@ -54,6 +54,14 @@ lib.recurseIntoAttrs (
>        };
>      };
>  
> +    simplebookmark = {
> +      scriptPath = "scripts/SimpleBookmark.lua";
> +      meta = {
> +        description = "Automatically or manually skip opening, intro, outro, and preview";

```suggestion
        description = "Simple bookmarks script based on assigning keys";
```
Or any other description that is accurate
