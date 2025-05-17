From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] haskellPackages: Stackage 23.19 -> 23.21
Date: Sat, 17 May 2025 10:35:13 +0000
Message-ID: <404362.c2888283112@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362#issuecomment-2888283112
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The step name sacrificed clarity for brevity, I fear.

I wondered about that, too. Quick fix could be to just flip the two branches, so that we get `staging master -> haskell-updates`? This should not matter for the call to `git merge-base`, right? In that case, reading too quickly would give you a merge of master into haskell-updates, which shouldn't be a problem.

If that's not enough, we can also just add another argument to the matrix and the reusable-workflow, to give a better job title.
