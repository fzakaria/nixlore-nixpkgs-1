From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: checkPhase is very slow
Date: Tue, 06 Feb 2024 06:26:10 +0000
Message-ID: <285362.c1928863517@nixpkgs.nixlore.dev>
In-Reply-To: <285362@nixpkgs.nixlore.dev>
References: <285362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285362#issuecomment-1928863517
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we not make the argument list too big for large projects this way?

I can't think of a reason this shouldn't work with big argument lists.

> katexochen if you get a chance, can you try your PR to build Kubernetes or some other large project?

Kubernetes package isn't affected by this, as its derivation overwrites the buildPhase and also don't execute tests. Any other idea for larger projects to test?
