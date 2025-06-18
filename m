From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lstr: add DieracDelta as maintainer; slim derivation
Date: Wed, 18 Jun 2025 16:27:48 +0000
Message-ID: <417874.c2984924559@nixpkgs.nixlore.dev>
In-Reply-To: <417874@nixpkgs.nixlore.dev>
References: <417874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417874#issuecomment-2984924559
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron No worries, it's a useful learning experience for me to see how others would package it! Yes, I'd like to be added as a maintainer as well.

Couple of questions about #417874  :

- Git only seems to be needed for tests (e.g. I think we can remove `libgit2` from `buildINputs`)
- I didn't seem to need `zlib` either when building. Is this needed? 
- Is there a standard way to decide when to use `fetchCrate` or `fetchFromGithub`  ?
