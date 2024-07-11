From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binwalk: migrate to fork, 2.4.1
Date: Thu, 11 Jul 2024 12:49:49 +0000
Message-ID: <326295.r2171802432@nixpkgs.nixlore.dev>
In-Reply-To: <326295@nixpkgs.nixlore.dev>
References: <326295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326295#pullrequestreview-2171802432
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Arch, Void, Exherbo, and MSYS2 all use this fork too. At a glance, the new upstream seems reputable, development looks reasonably active, and they seem to understand what a licence is…

Do you know how this might affect the weird test behaviour in https://github.com/NixOS/nixpkgs/pull/325623?

Result of `nixpkgs-review pr 326295` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ghidra-extensions.ghidraninja-ghidra-scripts

  11 packages built:

- binwalk (python312Packages.binwalk)
- binwalk.dist (python312Packages.binwalk.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- python311Packages.binwalk
- python311Packages.binwalk-full
- python311Packages.binwalk-full.dist
- python311Packages.binwalk.dist
- python312Packages.binwalk-full
- python312Packages.binwalk-full.dist

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
