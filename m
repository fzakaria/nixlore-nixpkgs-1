From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-27 -> 2.38-44 and patch for glibc possible memory corruption in qsort()
Date: Wed, 31 Jan 2024 23:44:17 +0000
Message-ID: <285050.c1920188124@nixpkgs.nixlore.dev>
In-Reply-To: <285050@nixpkgs.nixlore.dev>
References: <285050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285050#issuecomment-1920188124
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not surprised given that glibc doesn't seem to consider this a security issue given what I read in https://www.qualys.com/2024/01/30/qsort.txt: [...]

Yeah but at the same time the timeline in the Qualys advisory mention "We backported commit b9390ba to all current and past stable versions of the glibc" so I'm a bit confused.

The patch seems low risk enough to be included but if someone has a concern about it I can drop it from this PR and we can discuss about it in another PR.

> That said @LeSuisse would you mind rebasing against staging-next? This is a vulnerability that is OK to fast-track I think.

Done, thanks.
