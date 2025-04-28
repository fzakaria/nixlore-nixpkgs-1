From: "jeanlucthumm" <jeanlucthumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.spacy: Broken compilation
Date: Mon, 28 Apr 2025 18:01:01 +0000
Message-ID: <402089.c2836056227@nixpkgs.nixlore.dev>
In-Reply-To: <402089@nixpkgs.nixlore.dev>
References: <402089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402089#issuecomment-2836056227
X-GitHub-Login: jeanlucthumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is PR upstream that adds cython 3 support.

@kirillrdy Sorry just to clear up my understanding -- the compilation error is due to Cython major upgrade and spacy didn't have it pinned to previous version? And once PR is merged we can just bump spacy version in nixpkgs and that should fix everything?

~~Also do you have the link to the PR?~~

Found it: https://github.com/explosion/spaCy/pull/13788

I still don't understand why this is breaking for Python 3.12 (given `python312Packages`)
