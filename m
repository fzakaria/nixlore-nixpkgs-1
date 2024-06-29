From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver crashes
Date: Sat, 29 Jun 2024 18:47:42 +0000
Message-ID: <323396.c2198296950@nixpkgs.nixlore.dev>
In-Reply-To: <323396@nixpkgs.nixlore.dev>
References: <323396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2198296950
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the positive side, it seems the `hardware.graphics.package = config.hardware.nvidia.package;` workaround is indeed not necessary when `hardware.nvidia.modesetting.enable = true;`, but only when running the 555.82 NVIDIA driver (kernel 6.6.36). On NVIDIA 550.90.07 (kernel 6.9.7) the issue persists.

As for the other issue, given that after the two initial flukes the system does seem to boot, we should probably move to #311450.
