From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.latest: 555.58.02 -> 560.35.03
Date: Wed, 21 Aug 2024 15:39:24 +0000
Message-ID: <336334.c2302399783@nixpkgs.nixlore.dev>
In-Reply-To: <336334@nixpkgs.nixlore.dev>
References: <336334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336334#issuecomment-2302399783
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is unrelated to this update, [nvcc is incompatible with the current stdenv (gcc 13.3)](https://forums.developer.nvidia.com/t/identifier-float32-is-undefined-etc-cuda-12-2-0-gcc-13-1/258930/2)

@NixOS/cuda-maintainers might need to be solved on your side.
