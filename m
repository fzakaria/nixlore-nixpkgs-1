From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.beta: 565.57.01 -> 570.86.16
Date: Thu, 30 Jan 2025 17:55:44 +0000
Message-ID: <378069.c2625194273@nixpkgs.nixlore.dev>
In-Reply-To: <378069@nixpkgs.nixlore.dev>
References: <378069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378069#issuecomment-2625194273
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New files that need to be installed:
- [x] `libnvidia-sandboxutils.so.570.86.10`
  - next to `libcuda`
- [ ] `sandboxutils-filelist.json`
  - used by nvidia-container-toolkit, tbd output location
- [x] `nvngx_dlssg.dll`
  - wine lib, next to nvngx
- [x] `libnvidia-allocator.so.570.86.10` for 32-bit
  - looks like this was already done, it was just broken before
