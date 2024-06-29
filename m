From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver crashes
Date: Sat, 29 Jun 2024 19:23:43 +0000
Message-ID: <323396.c2198315624@nixpkgs.nixlore.dev>
In-Reply-To: <323396@nixpkgs.nixlore.dev>
References: <323396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2198315624
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The mesa NVK driver prints that warning on load, even if it is never actually used.

Would it still be logging this? Trying to create a swapchain through zink suggests to me it's not going through NVIDIA.
```
sddm-helper-start-wayland[1984]: "MESA: error: zink: could not create swapchain\n"
```
