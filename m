From: "lebensterben" <lebensterben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hardware.nvidia
Date: Sun, 01 Sep 2024 03:45:34 +0000
Message-ID: <338196.c2323150418@nixpkgs.nixlore.dev>
In-Reply-To: <338196@nixpkgs.nixlore.dev>
References: <338196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338196#issuecomment-2323150418
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To sum up, `hardware.nvidia.open` is non-optional and must be set now:

- When `true`, use open source NVIDIA kernel module, this is now recommended by NVIDIA, but it doesn't work with older drivers.
- When `false`, use proprietary kernel module. This is needed for people with older NVIDIA cards.

More information: https://developer.nvidia.com/blog/nvidia-transitions-fully-towards-open-source-gpu-kernel-modules/
