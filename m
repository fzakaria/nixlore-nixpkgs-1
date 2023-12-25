From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xserver with double NVIDIA Ti-1080 fails to start on NIXOS-23.11
Date: Mon, 25 Dec 2023 17:51:19 +0000
Message-ID: <276469.c1869068453@nixpkgs.nixlore.dev>
In-Reply-To: <276469@nixpkgs.nixlore.dev>
References: <276469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276469#issuecomment-1869068453
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae thanks. Before that I tried switching the driver and the kernel (separately and simultaneously) to the previous version, to my surprise, the error persisted. I ended up disabling Thunderbolt and enabling "Above 4G Decoding” in BIOS. This helped indeed. No need to tweak versions in nixpkgs. The only small problem is that PCI addresses changed, so my config no longer works as it was.
