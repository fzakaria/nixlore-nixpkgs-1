From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Thu, 06 Feb 2025 06:03:46 +0000
Message-ID: <330037.c2638918631@nixpkgs.nixlore.dev>
In-Reply-To: <330037@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#issuecomment-2638918631
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good to merge if `nix-build -A tests.rust-hooks` still works.

`error: attribute 'rust-hooks' in selection path 'tests.rust-hooks' not found`
