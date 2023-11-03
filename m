From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfml: fix build with clang 16
Date: Fri, 03 Nov 2023 21:55:01 +0000
Message-ID: <265293.c1793147438@nixpkgs.nixlore.dev>
In-Reply-To: <265293@nixpkgs.nixlore.dev>
References: <265293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265293#issuecomment-1793147438
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265293` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- dolphin-emu-primehack
- libretro.dolphin
- openrw
- retroarchFull

  8 packages built:

- antsimulator
- cutecapture
- dolphin-emu
- python310Packages.nocturne
- python310Packages.nocturne.dist
- python311Packages.nocturne
- python311Packages.nocturne.dist
- sfml
