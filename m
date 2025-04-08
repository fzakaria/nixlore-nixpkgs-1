From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Tue, 08 Apr 2025 16:06:05 +0000
Message-ID: <385960.r2750516595@nixpkgs.nixlore.dev>
In-Reply-To: <385960@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#pullrequestreview-2750516595
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty cool :-).

---

I'm kind of failing to see the value of `occursOnlyOrAfterInArray` compared to a two-step check of:

1. `elem1` in array
2. `elem1` strictly occurs after `elem2` (fails if `elem2` is not present).

Same for `occursOnlyOrBeforeInArray`.
