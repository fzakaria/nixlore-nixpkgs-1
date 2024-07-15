From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-plugins: add libsamplerate and ffmpeg plugins
Date: Mon, 15 Jul 2024 14:50:07 +0000
Message-ID: <288916.rc1677959867@nixpkgs.nixlore.dev>
In-Reply-To: <288916.patch.4dc89ac5b8c2@nixpkgs.nixlore.dev>
References: <288916@nixpkgs.nixlore.dev> <288916.patch.4dc89ac5b8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288916#discussion_r1677959867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
> @@ -1,4 +1,14 @@
> [...]
> +, lib
> +, pkg-config
> +, alsa-lib
> +, libogg
> +, libsamplerate
> +, ffmpeg
> +, libpulseaudio ? null
> +, libjack2 ? null

```suggestion
, libpulseaudio
, libjack2
```
overwriting dependencies with null is highly discouraged
