From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils-full: cp does not support the documented `--update=none-fail` option
Date: Fri, 02 May 2025 09:14:18 +0000
Message-ID: <403563.c2846741159@nixpkgs.nixlore.dev>
In-Reply-To: <403563@nixpkgs.nixlore.dev>
References: <403563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403563#issuecomment-2846741159
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream bug, which was fixed in 9.6.

See https://github.com/coreutils/coreutils/commit/de49e993ea8b6dcdf6cada3c0f44a6371514f952
