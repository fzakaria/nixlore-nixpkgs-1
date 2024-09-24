From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver crashes
Date: Tue, 24 Sep 2024 11:26:23 +0000
Message-ID: <323396.c2370993994@nixpkgs.nixlore.dev>
In-Reply-To: <323396@nixpkgs.nixlore.dev>
References: <323396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2370993994
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, `hardware.graphics.package = config.hardware.nvidia.package;` is no longer necessary for me on Kernel v6.10.11 with NVIDIA proprietary v560.35.03 (current latest/beta as of 3a4ac243bf3ec40a2cd558f1dfcfe540b42b62c6).
