From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Mon, 27 Nov 2023 22:30:12 +0000
Message-ID: <270429.rc1406841350@nixpkgs.nixlore.dev>
In-Reply-To: <270429.rc1406812797@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev> <270429.rc1406812797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#discussion_r1406841350
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -1,21 +1,36 @@
> [...]
> +        src = fetchgit {
> +          url = "https://git.ffmpeg.org/ffmpeg.git";
> +          rev = "n6.0.1";
> +          hash = "sha256-CalWjjjJpXs0qGlF4zqJps1k8OhCFkwjq8pHnjt6k30=";
> +        };
> +      };
> +    };
> +  };

No, I mean the section I selected; overriding openal. This should not be necessary. Openal will use ffmpeg-headless (6.1) but I don't see why that should cause any issues.
