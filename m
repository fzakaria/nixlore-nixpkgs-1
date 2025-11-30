From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: Add appdirs to propagatedBuildInputs
Date: Sun, 30 Nov 2025 12:55:38 +0000
Message-ID: <412129.r3521276992@nixpkgs.nixlore.dev>
In-Reply-To: <412129@nixpkgs.nixlore.dev>
References: <412129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412129#pullrequestreview-3521276992
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The problem which this PR fixes had also been reported in #436315, but that issue was closed by the reporter on the basis that it did not affect the upstream version of QMK, only some older forks.  Unfortunately, some manufacturers publish their modified versions of QMK firmware only in the form of some not really maintained fork, therefore increasing compatibility with such forks may make sense, especially when the change is really trivial.

The only potential issue is that [the `appdirs` module](https://github.com/ActiveState/appdirs) is deprecated by its upstream, so at some point it would probably be removed from Nixpkgs; but from a quick search there seems to be around 100 users of that package in Nixpkgs, so it's not quite dead yet.

Reviewed-by: sigprof <sigprof@users.noreply.github.com>
