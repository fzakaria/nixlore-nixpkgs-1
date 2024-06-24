From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phantom display on Plasma 6.1 Wayland on Nvidia
Date: Mon, 24 Jun 2024 08:43:33 +0000
Message-ID: <321603.c2185942263@nixpkgs.nixlore.dev>
In-Reply-To: <321603@nixpkgs.nixlore.dev>
References: <321603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321603#issuecomment-2185942263
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's set via `hardware.nvidia.modesetting.enable = true;` and I just confirmed that `cat /sys/module/nvidia_drm/parameters/modeset` prints `Y`.
