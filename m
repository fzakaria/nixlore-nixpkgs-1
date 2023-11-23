From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Thu, 23 Nov 2023 01:18:44 +0000
Message-ID: <267335.c1823716950@nixpkgs.nixlore.dev>
In-Reply-To: <267335@nixpkgs.nixlore.dev>
References: <267335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267335#issuecomment-1823716950
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR is safe because NVIDIA's official modprobe configuration includes the same line

https://github.com/NVIDIA/yum-packaging-nvidia-kmod-common/blob/68e8158621c320f6e209cb570311e7cde333f715/nvidia.conf#L13
