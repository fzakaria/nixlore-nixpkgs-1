From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cleanup overrides after linked pulls made it to hackage
Date: Mon, 18 Nov 2024 02:43:21 +0000
Message-ID: <356650.c2481817516@nixpkgs.nixlore.dev>
In-Reply-To: <356650@nixpkgs.nixlore.dev>
References: <356650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356650#issuecomment-2481817516
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wrote a little bash snippet with some grep and sed that'd grab everything shaped like a github pull url and curl the API to see whether it was closed so I could have a list of worth-trying removals rather than brute-force.

I could have sworn there was a tool for this but couldn't find it.
Of course the day after I finally write something, when cleaning old stuff, I find I had a local clone of https://github.com/guibou/krank from years ago.
