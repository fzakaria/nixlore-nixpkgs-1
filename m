From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=E2=80=9Cnix-env_--upgrade=E2=80=9D_says_=E2=80=9CUnsupport?= =?utf-8?q?ed_Nix_system:_aarch64-darwin=E2=80=9D?=
Date: Thu, 28 Dec 2023 18:41:43 +0000
Message-ID: <274817.c1871409329@nixpkgs.nixlore.dev>
In-Reply-To: <274817@nixpkgs.nixlore.dev>
References: <274817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274817#issuecomment-1871409329
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, the problem was not present in nixpkgs commit 8a5b9ee7b7a2b38267c9481f5c629c015108ab0d, and it was present by commit 41ac0bd371618db6dd67fd952cc5b3d6a9955a15. I would bisect, but it’s not clear to me how to point `nix-env` toward a specific commit. (According to [this page](https://nixos.org/guides/nix-pills/nix-search-paths.html), `nix-env` ignores `NIX_PATH`.)
