From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandex-music: 5.18.2 -> 5.23.2
Date: Tue, 22 Oct 2024 15:25:36 +0000
Message-ID: <350288.rc1810946275@nixpkgs.nixlore.dev>
In-Reply-To: <350288.rc1810063983@nixpkgs.nixlore.dev>
References: <350288@nixpkgs.nixlore.dev> <350288.rc1810063983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350288#discussion_r1810946275
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/ym_info.json b/pkgs/by-name/ya/yandex-music/ym_info.json
> @@ -1,14 +1,6 @@
> [...]
> -    "x64": "https://github.com/electron/electron/releases/download/v29.4.6/electron-v29.4.6-linux-x64.zip",
> -    "armv7l": "https://github.com/electron/electron/releases/download/v29.4.6/electron-v29.4.6-linux-armv7l.zip",
> -    "arm64": "https://github.com/electron/electron/releases/download/v29.4.6/electron-v29.4.6-linux-arm64.zip"
> -  }
> +  "version": "5.23.2",
> +  "exe_name": "Yandex_Music_x64_5.23.2.exe",
> +  "exe_link": "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_x64_5.23.2.exe",
> +  "exe_sha256": "3e15e650657dfbdcdf459b9fc37155be93c6a952c0079d65af3eca268be6f82f"

Okay! I've googled a bit and found the way to convert. Add conversion to unpdateScript
