From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: make pkgs splicedPackages when required
Date: Fri, 06 Dec 2024 17:18:08 +0000
Message-ID: <362499.c2523778576@nixpkgs.nixlore.dev>
In-Reply-To: <362499@nixpkgs.nixlore.dev>
References: <362499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362499#issuecomment-2523778576
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, `pkgsCross.aarch64-multiplatform.python3Packages.protobuf4.protobuf.__spliced` in the OP now fails with inf rec so it should be a recent regression
