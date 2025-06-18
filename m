From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Wed, 18 Jun 2025 12:05:43 +0000
Message-ID: <414495.c2983929752@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2983929752
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell TLS library is no longer pinned to 1.9.0 in master. I believe this resolves all current security concerns. That being said I do aknowledge that

> Finally, it seems abundantly clear that Elm is no longer properly maintained upstream. The compiler repo itself was last committed to almost two years ago. It does not seem appropriate for nixpkgs to include packages like this that are not maintained and require security downgrades to package. I understand there is still an active elm community, but until that community revives maintenance on its core tools and infrastructure, I think removal from nixpkgs could very well be the right decision.

is and will keep being problematic. The best we can do is try to resolve all problems as they arise until we will no longer be able to.

Unconfortable as this might be for people who are, like me, invested in keeping elm around I appriciate the honesty @ElvishJerricco
