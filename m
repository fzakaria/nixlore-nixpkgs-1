From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sun, 16 Jun 2024 17:06:48 +0000
Message-ID: <285941.c2171772845@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2171772845
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you share the error you are hitting on wayland? It wont launch for me on wayland (or maybe it's my gpu) in 4.2 and I'm wondering if it is a similar issue. 
```

Godot Engine v4.2.2.stable.mono.nixpkgs.15073afe3 - https://godotengine.org
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
Vulkan API 1.3.277 - Forward+ - Using Vulkan Device #0: NVIDIA - NVIDIA GeForce GTX 1060 6GB
WARNING: Invalid pipelines cache header.
     at: _load_pipeline_cache (drivers/vulkan/rendering_device_vulkan.cpp:9229)
 
free(): invalid pointer
Aborted (core dumped)

```
