From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Fri, 08 Mar 2024 07:33:59 +0000
Message-ID: <292144.c1985191032@nixpkgs.nixlore.dev>
In-Reply-To: <292144@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#issuecomment-1985191032
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, @drupol, do out of order commits lead to build/test failures or is it more a nice to have?

If you commit them one by one, yes. Committed all together, no.
That said, the logical order of things is, first add you as maintainer, so you can use your name in the new derivation you're introducing, just like pretty much everywhere else in `nixpkgs` git log history.
