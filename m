From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Minor LLVM improvements
Date: Sat, 08 Feb 2025 06:50:49 +0000
Message-ID: <333146.c2644548837@nixpkgs.nixlore.dev>
In-Reply-To: <333146@nixpkgs.nixlore.dev>
References: <333146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333146#issuecomment-2644548837
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Expose `mkPackage` in `llvmPackagesSets` so other packages / libraries could "import" an unpackaged LLVM version.

Hey @RossComputerGuy, I'm a bit late here. But shouldn't `mkPackage` also be inherited in all-packages.nix? or how should it be invoked?
