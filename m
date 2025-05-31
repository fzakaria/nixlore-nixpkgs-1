From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Sat, 31 May 2025 19:08:54 +0000
Message-ID: <412324.c2925598587@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-2925598587
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know exactly what qualifies as a "recent nvidia card"? [Their docs](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/install-guide.html) don't mention any requirements. Does it only need to support CUDA? If so, is my 1050 Ti (2016) new enough to repro this? Not sure if I cab help out here.
