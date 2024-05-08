From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: build wlroots form submodules
Date: Wed, 08 May 2024 17:14:43 +0000
Message-ID: <310144.c2101043172@nixpkgs.nixlore.dev>
In-Reply-To: <310144@nixpkgs.nixlore.dev>
References: <310144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310144#issuecomment-2101043172
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hyprland> wlroots 0.18.0-dev
hyprland>     drm-backend     : YES
hyprland>     x11-backend     : YES
hyprland>     libinput-backend: YES
hyprland>     xwayland        : YES
hyprland>     gles2-renderer  : YES
hyprland>     vulkan-renderer : NO
hyprland>     gbm-allocator   : YES
hyprland>     session         : YES
hyprland>     xcb-errors      : YES
hyprland>     egl             : YES
hyprland>     libliftoff      : YES

```

vulkan has been fully disabled in hyprland https://github.com/hyprwm/Hyprland/issues/5682
