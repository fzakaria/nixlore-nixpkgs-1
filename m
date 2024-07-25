From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `haskellPackages.cabal-install` on `haskell-updates`
Date: Thu, 25 Jul 2024 15:17:21 +0000
Message-ID: <328765.c2250648749@nixpkgs.nixlore.dev>
In-Reply-To: <328765@nixpkgs.nixlore.dev>
References: <328765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328765#issuecomment-2250648749
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, it isn't necessary to open issues for haskell-updates. That branch is expected to be broken at most times and is checked for regressions before every merge. If you feel something was missed, commenting on the pull request suffice in general.

In any case, this has been addressed on the branch.
