From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update i686-unknown-linux-gnu bootstrap-files
Date: Sun, 28 Jan 2024 19:39:11 +0000
Message-ID: <284542.c1913700526@nixpkgs.nixlore.dev>
In-Reply-To: <284542@nixpkgs.nixlore.dev>
References: <284542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284542#issuecomment-1913700526
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the build of `hello` and `mc` on `x86_64-linux` and `i686-linux`.

@lovesegfault WDYT of generating PRs like this one for occasional bootstrap files updates? Generated with https://github.com/NixOS/nixpkgs/pull/284541 . If the general form is fine we can tweak the specifics of the output and test it on this update.

The `i686` bootstrap files update itself is useful to fix 32-bit file api bugs: https://github.com/NixOS/nixpkgs/issues/253274
