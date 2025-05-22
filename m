From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Thu, 22 May 2025 16:38:48 +0000
Message-ID: <374771.c2901888776@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2901888776
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the LACT GUI is horribly broken. It looks like this, does not respond to any input, and outputs Vulkan errors from [GSK](https://en.wikipedia.org/wiki/GTK_Scene_Graph_Kit).

Does this also occur on Lact 6.0?

I tested 7.3 and it seems to be just fine.

```
❯  lact
2025-05-22T16:35:07.794111Z  INFO lact_gui::app: could not connect to socket: Could not connect to daemon: socket file not found
2025-05-22T16:35:07.794133Z  INFO lact_gui::app: using a local daemon
2025-05-22T16:35:07.801183Z  INFO lact_daemon::server::handler: AMDGPU DRM initialized
2025-05-22T16:35:07.801314Z  INFO lact_daemon::server::handler: initialized amdgpu controller for GPU 1002:164E-1458:D000-0000:12:00.0 at '/sys/class/drm/card1/device'
2025-05-22T16:35:07.801479Z  INFO lact_daemon::server::handler: initialized amdgpu controller for GPU 1002:73DF-1DA2:E445-0000:03:00.0 at '/sys/class/drm/card0/device'
2025-05-22T16:35:07.802021Z  INFO lact_daemon::server::handler: initialized 2 GPUs
```

No Vulkan error and it responds to inputs perfectly. I am on Hyprland (GTK and QT are both configured, the app is using a GTK backend as far as I can see)


https://github.com/user-attachments/assets/f53f5eed-9645-40b2-b5d8-8c67ba1b02ff
