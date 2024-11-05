From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surreal-engine: init at 2024-11-08
Date: Tue, 05 Nov 2024 17:36:39 +0000
Message-ID: <337069.c2457791800@nixpkgs.nixlore.dev>
In-Reply-To: <337069@nixpkgs.nixlore.dev>
References: <337069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337069#issuecomment-2457791800
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try with gamescope
> 
> ```
> gamescope --expose-wayland --backend sdl -- SurrealEngine /data/ut99-wine/drive_c/UnrealTournament
> ```

```
↪ gamescope --expose-wayland --backend sdl -- /nix/store/k4kaml0a4v1m5w1nfbzhm9pd5pb8wi11-surreal-engine-0-unstable-2024-11-04/bin/SurrealEngine ~/Games/UnrealTournament
[gamescope] [Info]  console: gamescope version 3.15.11 (gcc 13.3.0)
No CAP_SYS_NICE, falling back to regular-priority compute and threads.
Performance will be affected.
Your Wayland compositor does NOT support wp_presentation/presentation-time which is required for VK_KHR_present_wait and VK_KHR_present_id.
Please complain to your compositor vendor for support. Falling back to X11 window with less accurate present wait.
[gamescope] [Info]  vulkan: selecting physical device 'llvmpipe (LLVM 18.1.8, 128 bits)': queue family 0 (general queue family 0)
[gamescope] [Info]  vulkan: physical device does not support DRM format modifiers
[gamescope] [Error] vulkan: physical device doesn't support VK_EXT_physical_device_drm
terminate called without an active exception
fish: Job 1, 'gamescope --expose-wayland --ba…' terminated by signal SIGABRT (Abbruch)
```

![20241105_18h31m39s_grim](https://github.com/user-attachments/assets/23757624-3c5d-433a-a24d-c74d3da2e65c)

Let's just leave this at "system/setup is struggling, but in theory it *prolly* works fine on ARM" :sweat_smile:.

I'll give it a shot on x86_64 tonight, so we can push this PR along.
