From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 535.43.02 -> 545.23.06
Date: Thu, 19 Oct 2023 19:44:23 +0000
Message-ID: <261675.c1771604342@nixpkgs.nixlore.dev>
In-Reply-To: <261675@nixpkgs.nixlore.dev>
References: <261675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261675#issuecomment-1771604342
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the `nvidia-frontend` no longer exists in the open kernel module.

For now we should probably just match the behavior of `nvidia-modprobe` and hardcode `195` as the major device number for `nvidiactl`, `nvidia*` and `nvidia-modeset`.
