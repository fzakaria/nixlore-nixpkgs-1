From: "lxsameer" <lxsameer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm,mlir: Fix the install location of cmake modules
Date: Sat, 18 May 2024 16:27:38 +0000
Message-ID: <312675.c2118872974@nixpkgs.nixlore.dev>
In-Reply-To: <312675@nixpkgs.nixlore.dev>
References: <312675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312675#issuecomment-2118872974
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais It does not. I don't think we have any package that depends on MLIR. But it is broken and users won't be able to use it as it is.
