From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: drop libatomic workaround for riscv
Date: Sun, 17 Dec 2023 01:36:14 +0000
Message-ID: <274827.c1859008102@nixpkgs.nixlore.dev>
In-Reply-To: <274827@nixpkgs.nixlore.dev>
References: <274827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274827#issuecomment-1859008102
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `nix build .#pkgsCross.riscv64.numactl .#pkgsCross.riscv64.zstd .#pkgsCross.riscv64.glslang .#pkgsCross.riscv64.aws-sdk-cpp .#pkgsCross.riscv64.cmake .#pkgsCross.riscv64.libjxl`, but not `.#pkgsCross.riscv64.mariadb` due to dependency failure.
