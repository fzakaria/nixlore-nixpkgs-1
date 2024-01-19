From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Fri, 19 Jan 2024 14:48:49 +0000
Message-ID: <278984.rc1459140054@nixpkgs.nixlore.dev>
In-Reply-To: <278984.patch.d586d4dcef6f@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev> <278984.patch.d586d4dcef6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1459140054
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -159,3 +159,7 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - QtMultimedia has changed its default backend to `QT_MEDIA_BACKEND=ffmpeg` (previously `gstreamer` on Linux or `darwin` on MacOS).
>    The previous native backends remain available but are now minimally maintained. Refer to [upstream documentation](https://doc.qt.io/qt-6/qtmultimedia-index.html#ffmpeg-as-the-default-backend) for further details about each platform.
> +
> +- The `drbd` package has been updated from `9.19.1` to `9.27.0`.

The NixOS release notes don't need every version bump. The line below is appropriate however.
