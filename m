From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: replace use of system mkdir, ln, and sh binaries
Date: Tue, 01 Jul 2025 08:25:32 +0000
Message-ID: <421414.c3022586579@nixpkgs.nixlore.dev>
In-Reply-To: <421414@nixpkgs.nixlore.dev>
References: <421414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421414#issuecomment-3022586579
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one more hard-coded path in the builtin tools, which is `/bin/sh` used for shell script build phases, but since Nix hardcodes that as an allowed path in the macos sandbox I figured it was fine to leave that one alone.
