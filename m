From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Mon, 13 Jan 2025 15:27:36 +0000
Message-ID: <371260.c2587430440@nixpkgs.nixlore.dev>
In-Reply-To: <371260@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#issuecomment-2587430440
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you run `git log master..cursor-add-platforms` for me

https://paste.ee/p/iwoQNhNz


I think this is what happened:
I forked the nixpkgs repo
I made a change on master of fork
tried to revert that change on master of fork
then I made a branch
made changes to that branch
the whole thing was still messed up

should I maybe start over with a fresh fork? the only file I've changed is contributors and the cursor package
