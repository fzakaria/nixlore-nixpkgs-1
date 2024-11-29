From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 29 Nov 2024 19:59:11 +0000
Message-ID: <360151.rc1863900424@nixpkgs.nixlore.dev>
In-Reply-To: <360151.rc1863821822@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.rc1863821822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1863900424
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
> @@ -15331,15 +18252,91 @@
> [...]
> +            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12658423.zip"
> +          },
> +          {
> +            "os": "macosx",
> +            "sha1": "88d045da40b76e9ff0893c4b477866bf0119ecd1",
> +            "size": 320263693,
> +            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-12658423.zip"
> +          },

Sure. I’m a Linux user myself but I can test this out on macOS, both aarch64 and x86, on github actions 

thanks!
