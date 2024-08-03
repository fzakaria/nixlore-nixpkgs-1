From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Take nested env.NIX_CFLAGS_LINK into account when making static binaries
Date: Sat, 03 Aug 2024 11:19:44 +0000
Message-ID: <331964.c2266680692@nixpkgs.nixlore.dev>
In-Reply-To: <331964@nixpkgs.nixlore.dev>
References: <331964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331964#issuecomment-2266680692
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build of `pkgsStatic.boost`.
