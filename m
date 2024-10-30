From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-image-viewer: init at 0-unstable-2023-03-03
Date: Wed, 30 Oct 2024 11:24:16 +0000
Message-ID: <347323.rc1822417681@nixpkgs.nixlore.dev>
In-Reply-To: <347323.patch.06cc9e73094a@nixpkgs.nixlore.dev>
References: <347323@nixpkgs.nixlore.dev> <347323.patch.06cc9e73094a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347323#discussion_r1822417681
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix b/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
> @@ -0,0 +1,52 @@
> [...]
> +        sourceRoot = "source/scripts";
> +
> +        passthru = {
> +          updateScript = unstableGitUpdater { };
> +        };
> +
> +        meta = {
> +          description = "configuration, scripts and tips for using mpv as an image viewer";

```suggestion
          description = "Configuration, scripts and tips for using mpv as an image viewer";
```
