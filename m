From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invidtui: init at 0.3.6
Date: Mon, 27 Nov 2023 15:51:27 +0000
Message-ID: <270410.rc1406375036@nixpkgs.nixlore.dev>
In-Reply-To: <270410.r1750763000@nixpkgs.nixlore.dev>
References: <270410@nixpkgs.nixlore.dev> <270410.r1750763000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270410#discussion_r1406375036
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/invidtui/default.nix b/pkgs/applications/video/invidtui/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-zUr0zrIJPpqhHvL7PFFN7cgcgBXV+WHO/eRes7+HzxM=";
> +  };
> +
> +  vendorHash = "sha256-cKvY3/3N3SESBVol7Af3M3mJaPwxLzd/rKN8P+qh7sY=";
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ yt-dlp ffmpeg mpv ];

```suggestion
```
This shouldn't be needed since the program is patched with absolute paths to these
