From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] haskellPackages: update hackage
Date: Sat, 14 Sep 2024 21:02:59 +0000
Message-ID: <339272.c2351154118@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272#issuecomment-2351154118
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dhall etc. regressions are fixed by passing `--with-curses-*` again. I'll have to investigate if that's fine to do or causes other problems. Edit: proposed fix at #342018.

The pcg-random regression remains a mystery. `ExitFailure (-11)` may indicate a segmentation fault of some kind. I'll try bisecting.
