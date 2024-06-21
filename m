From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.haskell.cabalSdist.localFromCabalSdist: prevent unnecessary rebuilds
Date: Fri, 21 Jun 2024 02:58:01 +0000
Message-ID: <321246.c2181904340@nixpkgs.nixlore.dev>
In-Reply-To: <321246@nixpkgs.nixlore.dev>
References: <321246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321246#issuecomment-2181904340
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test that was broken as a result of #320572 (which this PR reverts, contrary to the headmatter) is `tests.haskell.cabalSdist.assumptionLocalHasDirectReference`, added in #174176.
