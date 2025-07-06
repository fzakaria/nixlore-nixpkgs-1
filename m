From: "bwhmather" <bwhmather@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ssort: disable for >=3.13
Date: Sun, 06 Jul 2025 21:02:06 +0000
Message-ID: <405620.c3042595422@nixpkgs.nixlore.dev>
In-Reply-To: <405620@nixpkgs.nixlore.dev>
References: <405620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405620#issuecomment-3042595422
X-GitHub-Login: bwhmather
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 0.15.0.

> I assumed that correctness cannot be guaranteed when new python builtins are introduced, which seems to be the case.

This was the case, but might not be any more as we've made ssort a fair bit more tolerant of missing dependencies over the last few releases.  May be able to remove the list and drop the test.  In any case, new python releases tend to break ssort as it needs to be able to handle all python syntax.
