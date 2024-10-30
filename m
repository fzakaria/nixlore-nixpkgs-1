From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-image-viewer: init at 0-unstable-2023-03-03
Date: Wed, 30 Oct 2024 11:24:28 +0000
Message-ID: <347323.rc1822417911@nixpkgs.nixlore.dev>
In-Reply-To: <347323.patch.06cc9e73094a@nixpkgs.nixlore.dev>
References: <347323@nixpkgs.nixlore.dev> <347323.patch.06cc9e73094a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347323#discussion_r1822417911
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix b/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
> @@ -0,0 +1,52 @@
> [...]
> +            such case.
> +
> +            Each mpv-image-viewer script can be used on its own without depending on
> +            any of the others. Refer to the README and script-opts/ directory for
> +            additional configuration tips or examples.
> +          '';
> +          homepage = "https://github.com/occivink/mpv-image-viewer";
> +          license = with lib.licenses; [ unlicense ];

```suggestion
          license = lib.licenses.unlicense;
```
