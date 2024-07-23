From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Warn about deprecated coqhammer package
Date: Tue, 23 Jul 2024 10:00:30 +0000
Message-ID: <329362.c2244779171@nixpkgs.nixlore.dev>
In-Reply-To: <329362@nixpkgs.nixlore.dev>
References: <329362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329362#issuecomment-2244779171
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I don't know how to express the fact that the coqhammer-tactic package only exist for more recent versions of Coq. Currently it's just a dummy duplicate of coqhammer for older versions, not nice but maybe acceptable (we have the same problem with mathcomp-classical, a recent subpackage of mathcomp-analysis and AFAIR we didn't found a nicer solution).
