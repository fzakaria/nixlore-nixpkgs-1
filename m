From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: define the differences in `valgrind` and `valgrind-light` on search.nixos.org
Date: Fri, 06 Sep 2024 14:39:51 +0000
Message-ID: <340107.c2334212019@nixpkgs.nixlore.dev>
In-Reply-To: <340107@nixpkgs.nixlore.dev>
References: <340107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340107#issuecomment-2334212019
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the current definition of `valgrind-light` the only difference is no `gdb` hardcoding as a dependency (`gdb` is usually not needed for non-interactive use like tests): https://github.com/NixOS/nixpkgs/blob/f6330df71841e65bdb2e0afd196b6fd88f0a1c6b/pkgs/top-level/all-packages.nix#L19126
