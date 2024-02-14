From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update x86_64-unknown-linux-gnu bootstrap-files
Date: Wed, 14 Feb 2024 20:59:18 +0000
Message-ID: <288866.c1944581125@nixpkgs.nixlore.dev>
In-Reply-To: <288866@nixpkgs.nixlore.dev>
References: <288866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288866#issuecomment-1944581125
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two main changes here:
- toolchain updates for past 4 years from 2019
- now we use `x86_64-linux` `busybox` to bootstrap `x86_64-linux` system and avoid `i686-linux` binaries


I built my whole `system` with it without any problems. /cc @lovesegfault in case it's fine to upload the binaries.
