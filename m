From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Wed, 25 Jun 2025 20:39:17 +0000
Message-ID: <419750.c3006079930@nixpkgs.nixlore.dev>
In-Reply-To: <419750@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#issuecomment-3006079930
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the version of libmathdx used is too new: https://github.com/NVIDIA/warp/blob/v1.7.2.post1/deps/libmathdx-deps.packman.xml
