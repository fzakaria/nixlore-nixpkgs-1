From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Thu, 15 Feb 2024 18:15:48 +0000
Message-ID: <288992.rc1491427996@nixpkgs.nixlore.dev>
In-Reply-To: <288992.patch.29a5680fda42@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.patch.29a5680fda42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1491427996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      desktopName = "Stereotool-Alsa";
> +      exec = "stereo_tool_gui";
> +      icon = "stereo-tool-icon";
> +      comment = "Broadcast Audio Processing";
> +      categories = [ "AudioVideo" "Audio" "AudioVideoEditing" ];
> +    })
> +    (makeDesktopItem {
> +      name = "${pname}-jack";

```suggestion
      name = "stereotool-alsa";
      desktopName = "Stereotool-Alsa";
      exec = "stereo_tool_gui";
      icon = "stereo-tool-icon";
      comment = "Broadcast Audio Processing";
      categories = [ "AudioVideo" "Audio" "AudioVideoEditing" ];
    })
    (makeDesktopItem {
      name = "stereotool-jack";
```
