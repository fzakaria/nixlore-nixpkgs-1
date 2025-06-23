From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: 0.8.7 -> 0.8.8
Date: Mon, 23 Jun 2025 16:04:14 +0000
Message-ID: <419302.c2997049877@nixpkgs.nixlore.dev>
In-Reply-To: <419302@nixpkgs.nixlore.dev>
References: <419302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419302#issuecomment-2997049877
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

damn. I see now. OK I think we have 2 options:

- we can target haskell-updates and thus be at mercy of merge of that branch
- we can try to suggest to haskell-maintainers that we would like to merge the elm-instrument to master separately from haskell-updates to unblock ourselves.

There is also a little bit of irony that I plan to remove elm-instrument anyway. Its only purpose is as a dependecy of elm-coverage which also depends on elmi-to-json. But elm-coverage is unmaitained and a bit problematic. I belive even broken in master. So actually once dust setteles I will just probably ditch it.
