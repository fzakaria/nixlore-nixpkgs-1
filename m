From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 29 Nov 2024 18:24:43 +0000
Message-ID: <360151.rc1863840788@nixpkgs.nixlore.dev>
In-Reply-To: <360151.rc1863821822@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.rc1863821822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1863840788
X-GitHub-Login: hadilq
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

Interesting! You are right! Let me check! We may need to iterate like this multiple times, since I don't have access to an aarch64 CPU, right now!
