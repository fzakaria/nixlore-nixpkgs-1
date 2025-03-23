From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: generate static executables when isStatic
Date: Sun, 23 Mar 2025 07:25:39 +0000
Message-ID: <390021.c2746066886@nixpkgs.nixlore.dev>
In-Reply-To: <390021@nixpkgs.nixlore.dev>
References: <390021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390021#issuecomment-2746066886
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix#L64

This basically causes no shlibs to be built. The primary consequence of this is that libgcc_s.so is not built, so no shared libraries can be linked.
