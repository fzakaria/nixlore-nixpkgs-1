From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Add toplevel jobs for all ghc versions
Date: Fri, 10 Nov 2023 15:20:00 +0000
Message-ID: <266682.c1805924118@nixpkgs.nixlore.dev>
In-Reply-To: <266682@nixpkgs.nixlore.dev>
References: <266682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266682#issuecomment-1805924118
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.

We could also just add one expression with "haskell-language-server-all = ... ["90" "92" "94" "96];};" but that would be a more useless top-level attribute in comparison to the ones proposed here.
