From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver crashes
Date: Sat, 29 Jun 2024 17:30:36 +0000
Message-ID: <323396.c2198270061@nixpkgs.nixlore.dev>
In-Reply-To: <323396@nixpkgs.nixlore.dev>
References: <323396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2198270061
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hardware.nvidia.sync.enable = true;

this option does not exist.

> NVK requires nouveau.

This does not necessarily indicate an issue. The mesa NVK driver prints that warning on load, even if it is never actually used.

Have you enabled `hardware.nvidia.modesetting.enable`? When DRM is involved it is required.
