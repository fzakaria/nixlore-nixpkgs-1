From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sun, 13 Oct 2024 18:06:48 +0000
Message-ID: <339874.rc1798473132@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.9affa2c17d26@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.9affa2c17d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1798473132
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
> @@ -5,11 +5,14 @@
> [...]
>    ninja,
> +  addDriverRunpath,
>    pkg-config,
>    libXcomposite,
>    libpulseaudio,
> +  dbus,
>    ffmpeg,
>    wayland,

```suggestion
  wayland,
  vulkan-headers,
```
