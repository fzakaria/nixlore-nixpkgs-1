From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] sing-box: clean up
Date: Sat, 24 May 2025 00:56:22 +0000
Message-ID: <410175.c2906187643@nixpkgs.nixlore.dev>
In-Reply-To: <410175@nixpkgs.nixlore.dev>
References: <410175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410175#issuecomment-2906187643
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, it would be good to use `-x` when backporting commits.

- It is possible to find out which commit is backported by just checking git log.
- Some CI checks will run if `-x` is used.

Her is the [doc](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes).
