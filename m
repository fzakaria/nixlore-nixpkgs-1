From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add mainProgram attribute to lisp compilers
Date: Sat, 23 Nov 2024 13:21:58 +0000
Message-ID: <358036.c2495478244@nixpkgs.nixlore.dev>
In-Reply-To: <358036@nixpkgs.nixlore.dev>
References: <358036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358036#issuecomment-2495478244
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changes look good. commit message should be changed before merging. our conventions are [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions), though the edge case here of changes small enough to not warrant distinct commits but which affect multiple packages is under-documented. in this case, we write it "treewide: (description of changes)", like "treewide: add `meta.mainProgram` to lisp compilers". [here's a recent example](https://github.com/NixOS/nixpkgs/pull/354024) of a similar commit.
