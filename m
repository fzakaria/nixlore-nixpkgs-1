From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] skytemple: update dependencies to fix build
Date: Sun, 11 Feb 2024 21:13:08 +0000
Message-ID: <286131.c1937871359@nixpkgs.nixlore.dev>
In-Reply-To: <286131@nixpkgs.nixlore.dev>
References: <286131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286131#issuecomment-1937871359
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286131` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.skytemple-ssb-debugger
- python311Packages.skytemple-ssb-debugger.dist
- skytemple
- skytemple.dist

  4 packages failed to build:

- python311Packages.skytemple-rust
- python311Packages.skytemple-rust.dist
- python312Packages.skytemple-rust
- python312Packages.skytemple-rust.dist

  4 packages built:

- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
