From: "Avimitin" <Avimitin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: link circt-llvm headers and libs to circt install dir
Date: Tue, 19 Dec 2023 03:42:28 +0000
Message-ID: <274755.c1862067157@nixpkgs.nixlore.dev>
In-Reply-To: <274755@nixpkgs.nixlore.dev>
References: <274755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274755#issuecomment-1862067157
X-GitHub-Login: Avimitin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to add circt llvm into propagatedBuildInput, but I finally found out that chisel user just manually add include and link flag against the circt install path, so any of the Nix way won't do the trick. So I have no way but to link these llvm headers and libraries to circt install path.
