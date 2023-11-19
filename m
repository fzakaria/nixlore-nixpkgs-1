From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.writerside: init at 232.10165
Date: Sun, 19 Nov 2023 19:55:25 +0000
Message-ID: <265628.c1817960655@nixpkgs.nixlore.dev>
In-Reply-To: <265628@nixpkgs.nixlore.dev>
References: <265628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265628#issuecomment-1817960655
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265628` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jetbrains.writerside

Builds and runs fine. I was initially thrown off by all the binaries suffixed `.sh`, but the desktop entry points to the right entrypoint, so it should be fine.

There is a file `${out}/writerside/bin/restart.py` with the shebang `#!/usr/bin/env python3` but rewriting it to the store might make for a worse developer experience in virtual environments. Thoughts @edwtjo?
