From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] haskellPackages: update stackage and hackage
Date: Thu, 09 Nov 2023 10:30:34 +0000
Message-ID: <262645.c1803569137@nixpkgs.nixlore.dev>
In-Reply-To: <262645@nixpkgs.nixlore.dev>
References: <262645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262645#issuecomment-1803569137
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the monad-bayes situation is the only thing which needs fixing. This PR has been open quite a while.

I don’t think waiting for the upstream fix to be merged and then bumping hackage is a good option, because the branch is otherwise ready to merge. Let’s either apply the patch or disable the checks now and rip them out in the next iteration.
