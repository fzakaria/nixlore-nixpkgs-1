From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_17
Date: Fri, 08 Nov 2024 17:26:30 +0000
Message-ID: <354497.c2465364723@nixpkgs.nixlore.dev>
In-Reply-To: <354497@nixpkgs.nixlore.dev>
References: <354497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354497#issuecomment-2465364723
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

w00t

```
git bisect start
# status: waiting for both good and bad commits
# bad: [50f7983ec7f534bdcd8dfd2491c06dfce6e59ba9] openbsd.stand: init (#353925)
git bisect bad 50f7983ec7f534bdcd8dfd2491c06dfce6e59ba9
# status: waiting for good commit(s), bad commit known
# good: [08ee597a5ffd59e6f3ff63a11a3254fd6f0bcde2] ocamlPackages.ptime: 1.1.0 -> 1.2.0 (#348415)
git bisect good 08ee597a5ffd59e6f3ff63a11a3254fd6f0bcde2
# good: [1d3034c8eacfc1e64d550f175a852c1d507a48d4] clairvoyant: 3.1.7 -> 3.1.8 (#352683)
git bisect good 1d3034c8eacfc1e64d550f175a852c1d507a48d4
# good: [5924f0ed791d4a7c3ecde85d6cebc8b757207a4c] ente-cli: init at 0.2.2 (#343618)
git bisect good 5924f0ed791d4a7c3ecde85d6cebc8b757207a4c
# bad: [33d60dbc3c44286e2821af85543b82efa0e281df] home-assistant: 2024.10.4 -> 2024.11.0 (#354094)
git bisect bad 33d60dbc3c44286e2821af85543b82efa0e281df
# good: [24dc51430cfaa07cf5a4ba722021368129909631] python312Packages.htseq: 2.0.4 -> 2.0.9 (#354042)
git bisect good 24dc51430cfaa07cf5a4ba722021368129909631
# bad: [25fd9eb364f8c366114369543235accf54ab7346] tpi: 1.0.6 -> 1.0.7 (#354185)
git bisect bad 25fd9eb364f8c366114369543235accf54ab7346
# bad: [a759676266821f640f2416bb8f815c6a8171307f] Merge master into haskell-updates
git bisect bad a759676266821f640f2416bb8f815c6a8171307f
# bad: [ae929641efde1f5826b9c202a5686bc18df94978] haskell.packages.ghc9101.warp: 3.4.2 -> 3.4.3
git bisect bad ae929641efde1f5826b9c202a5686bc18df94978
# bad: [1277fb618e323764021e1fb3c93bf6f63ed75b2e] yi: re-init at 0.19.2
git bisect bad 1277fb618e323764021e1fb3c93bf6f63ed75b2e
# bad: [ac2e249e7a5a883f5dd7c4e466015e2dc967d531] Merge master into haskell-updates
git bisect bad ac2e249e7a5a883f5dd7c4e466015e2dc967d531
# bad: [3d0c9fa74842c1a005157293f5456ffe9df9fbe3] Merge master into haskell-updates
git bisect bad 3d0c9fa74842c1a005157293f5456ffe9df9fbe3
# bad: [73e66bb824a9ed2996137e41c849298dd44db944] Merge master into haskell-updates
git bisect bad 73e66bb824a9ed2996137e41c849298dd44db944
# first bad commit: [73e66bb824a9ed2996137e41c849298dd44db944] Merge master into haskell-updates
```

This looks like another funny story I can tell when I found the answer.
