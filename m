From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.6.2 -> 1.7.1
Date: Sun, 17 Mar 2024 17:50:00 +0000
Message-ID: <296653.rc1527571665@nixpkgs.nixlore.dev>
In-Reply-To: <296653.patch.b0b91133dc59@nixpkgs.nixlore.dev>
References: <296653@nixpkgs.nixlore.dev> <296653.patch.b0b91133dc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296653#discussion_r1527571665
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix

>        >   Could not get Cuda compute cap: `nvidia-smi` failed. Ensure that you have CUDA installed and that `nvidia-smi` is in your PATH.
>       >

Does that happen at build time? Nvidia-smi comes with the driver and we don't link it directly (although we didn't test if we can abuse this)
