From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Fri, 16 Feb 2024 10:07:00 +0000
Message-ID: <288992.rc1492233708@nixpkgs.nixlore.dev>
In-Reply-To: <288992.rc1491427996@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.rc1491427996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1492233708
X-GitHub-Login: kirillrdy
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

https://github.com/NixOS/nixpkgs/issues/277994
