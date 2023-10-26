From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: fix build against curl-8.4
Date: Thu, 26 Oct 2023 10:05:12 +0000
Message-ID: <263450.r1699213252@nixpkgs.nixlore.dev>
In-Reply-To: <263450@nixpkgs.nixlore.dev>
References: <263450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263450#pullrequestreview-1699213252
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

it builds fine but wouldn't start from wayland/sway with nvidia card (for a datapoint) 
```
➜ warzone2100 
warning: queue 0x1a52010 destroyed while proxies still attached:
  wl_registry@28 still attached
xkbcommon: ERROR: Couldn't read Compose file /nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/share/X11/locale/: No such device
info    |12:04:10: [wzChangeFullscreenDisplayMode:2058] Changing fullscreen mode to [0] 0x0
info    |12:04:10: [wzChangeFullscreenDisplayMode:2097] Getting desktop display mode
fatal   |12:04:10: [createGLContext:185] OpenGL initialization did not give double buffering! (0)
fatal   |12:04:10: [createGLContext:186] Double buffering is required for this game!
error   |12:04:10: [_initialize:2097] Failed to create OpenGL context
fatal   |12:04:10: [wzMainScreenSetup:3132] gfx_api::context::get().initialize failed for backend: opengl
warning: queue 0x1a62d50 destroyed while proxies still attached:
  zwp_linux_dmabuf_feedback_v1@38 still attached
  zwp_linux_dmabuf_feedback_v1@31 still attached
  zwp_linux_dmabuf_v1@32 still attached
```

Reviewed-by: teto <teto@users.noreply.github.com>
