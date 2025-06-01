From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Sun, 01 Jun 2025 21:12:21 +0000
Message-ID: <395169.c2927911345@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2927911345
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the patch fails to apply; which branch/commit are you basing this against? I'm using today's nixpkgs-unstable:
```
File src/other/dyldinfo.cpp is read-only; trying to patch anyway
patching file src/other/dyldinfo.cpp
applying patch /nix/store/p51vwfqqg4mpcbx7clmc0ijdzh9j2x2m-0018-Use-STL-containers-instea>
patching file src/abstraction/Containers.h
applying patch /nix/store/3yr7kpjpgibddi2qah2z9g05braii3rq-Dedupe-RPATH-entries.patch
patching file src/ld/HeaderAndLoadCommands.hpp
Hunk #2 FAILED at 586.
1 out of 3 hunks FAILED -- saving rejects to file src/ld/HeaderAndLoadCommands.hpp.rej
```
