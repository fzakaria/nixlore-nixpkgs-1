From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: PRIME offloading: Explain how to run Xorg on Intel
Date: Sat, 31 May 2025 13:02:28 +0000
Message-ID: <412648.c2925161657@nixpkgs.nixlore.dev>
In-Reply-To: <412648@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648#issuecomment-2925161657
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If intel offloading is not working correctly that means this section: https://github.com/nh2/nixpkgs/blob/nvidia-offload-docs-enable-xorg-modesetting/nixos%2Fmodules%2Fhardware%2Fvideo%2Fnvidia.nix#L506-L545 should be updated, not the documentation. With nvidia prime you should only have to add the nvidia driver then which `<name>busid` you set determines the other type of gpu
