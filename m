From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xserver with double NVIDIA Ti-1080 fails to start on NIXOS-23.11
Date: Sun, 24 Dec 2023 13:24:09 +0000
Message-ID: <276469.c1868516585@nixpkgs.nixlore.dev>
In-Reply-To: <276469@nixpkgs.nixlore.dev>
References: <276469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276469#issuecomment-1868516585
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats quite a large jump in versions, but I found the following solution on the nvidia forum: https://forums.developer.nvidia.com/t/nvrm-this-pci-i-o-region-assigned-to-your-nvidia-device-is-invalid/229899

It might be related to the fact that newer drivers support resizable bar, so please try to see if the solution resolves your issue.
