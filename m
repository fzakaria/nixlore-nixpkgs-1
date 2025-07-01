From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: replace use of system mkdir, ln, and sh binaries
Date: Tue, 01 Jul 2025 08:34:41 +0000
Message-ID: <421414.c3022653614@nixpkgs.nixlore.dev>
In-Reply-To: <421414@nixpkgs.nixlore.dev>
References: <421414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421414#issuecomment-3022653614
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> allowed path in the macos sandbox

But not on Linux, and the package is not Darwin-only. Maybe patch it too? Or does `patchShebangs` take care of it?
