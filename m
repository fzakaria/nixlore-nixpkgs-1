From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.{clang,mlir}: Mark big-parallel
Date: Wed, 30 Jul 2025 19:27:14 +0000
Message-ID: <401669.c3137570532@nixpkgs.nixlore.dev>
In-Reply-To: <401669@nixpkgs.nixlore.dev>
References: <401669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401669#issuecomment-3137570532
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm no longer able to compile Clang successfully with this setting enabled.

Have you tried changing `--cores` to limit things?
