From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-image-viewer: init at 0-unstable-2023-03-03
Date: Thu, 28 Nov 2024 20:21:14 +0000
Message-ID: <347323.rc1862659341@nixpkgs.nixlore.dev>
In-Reply-To: <347323.patch.06cc9e73094a@nixpkgs.nixlore.dev>
References: <347323@nixpkgs.nixlore.dev> <347323.patch.06cc9e73094a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347323#discussion_r1862659341
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix b/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    detect-image = mkScript "detect-image";
> +    equalizer = mkScript "equalizer";
> +    freeze-window = mkScript "freeze-window";
> +    image-positioning = mkScript "image-positioning";
> +    minimap = mkScript "minimap";
> +    ruler = mkScript "ruler";
> +    status-line = mkScript "status-line";

It would be nice to have descriptions for each script, which you can take from upstream's readme.

`occivink.nix` has an example of how to do so without having to duplicate a lot of code.
