From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: keep compiling master
Date: Mon, 23 Dec 2024 14:53:48 +0000
Message-ID: <367074.c2559848362@nixpkgs.nixlore.dev>
In-Reply-To: <367074@nixpkgs.nixlore.dev>
References: <367074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367074#issuecomment-2559848362
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl CI green both here and on https://github.com/coq-community/coq-nix-toolbox/pull/305 (also tested master on mathcomp: https://github.com/math-comp/math-comp/pull/1316 )

In the longer run, we should rather do an actual rocq package (I'm on it) but meanwhile, this enables to keep testing coq master in CIs.
