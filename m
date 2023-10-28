From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-arch: Failed to 'dlopen' libhsa-runtime64.so
Date: Sat, 28 Oct 2023 18:17:57 +0000
Message-ID: <263952.c1783889577@nixpkgs.nixlore.dev>
In-Reply-To: <263952@nixpkgs.nixlore.dev>
References: <263952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263952#issuecomment-1783889577
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, even with ``rocm-runtime``, in ``nix-shell`` it's still not working.
It does work with ``LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${rocmPackages.rocm-runtime}/lib amdgpu-arch``
I'll look into it further.
