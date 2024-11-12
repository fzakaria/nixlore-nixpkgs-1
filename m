From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3: 4.23 -> 4.24
Date: Tue, 12 Nov 2024 15:09:55 +0000
Message-ID: <355441.rc1838274340@nixpkgs.nixlore.dev>
In-Reply-To: <355441.rc1838186754@nixpkgs.nixlore.dev>
References: <355441@nixpkgs.nixlore.dev> <355441.rc1838186754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355441#discussion_r1838274340
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -79,16 +139,20 @@ stdenv.mkDerivation rec {
> [...]
> +      modulistic
> +      fpletz
> +    ];
>      mainProgram = "i3";
> -    license     = licenses.bsd3;
> -    platforms   = platforms.all;
> +    license = licenses.bsd3;
> +    platforms = platforms.all;

Apparently, it does work on darwin: https://www.reddit.com/r/unixporn/comments/1bly4i3/i3_i3_on_macos/ :joy: 

I'm going to restrict the platforms to unix, though, IMHO that makes the most sense.
