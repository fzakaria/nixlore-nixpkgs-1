From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: orjson on RISC-V
Date: Thu, 28 Mar 2024 18:20:13 +0000
Message-ID: <279133.c2025841608@nixpkgs.nixlore.dev>
In-Reply-To: <279133@nixpkgs.nixlore.dev>
References: <279133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279133#issuecomment-2025841608
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is still still open? Cross compiling via `nix build nixpkgs#pkgsCross.riscv64.python311Packages.orjson` works for me.
