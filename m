From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: PRIME offloading: Explain how to run Xorg on Intel
Date: Sat, 31 May 2025 22:42:26 +0000
Message-ID: <412648.c2925893411@nixpkgs.nixlore.dev>
In-Reply-To: <412648@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648#issuecomment-2925893411
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Troubleshooting section. If I remember correctly, the stray X process has occurred before since I first introduced this (or at least someone else did). Might be a problem with really Intel iGPUs.

https://download.nvidia.com/XFree86/Linux-x86_64/440.64/README/primerenderoffload.html
