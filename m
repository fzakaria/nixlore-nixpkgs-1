From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode-bin: fix build with python 3.14; renode-unstable{,-bin}: set pos for nixpkgs-update
Date: Fri, 11 Dec 2026 16:51:07 +0000
Message-ID: <589986.c7627793396@nixpkgs.nixlore.dev>
In-Reply-To: <589986@nixpkgs.nixlore.dev>
References: <589986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589986#issuecomment-7627793396
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this work. #600583 removes `renode-bin` and `renode-unstable-bin` in favor of the source builds `renode` and `renode-unstable`, so I think this PR is superseded by it.

- The `pos = __curPos` change for `renode-unstable` is in #600583, with you as co-author.
- The robotframework isatty backport is not necessary at this time, because the source build pins Python 3.13. When `renode` moves to Python 3.14, we will need it again.
