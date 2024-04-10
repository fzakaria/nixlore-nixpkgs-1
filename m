From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-cherry-picks.sh maintainer script: fix handling of cherry-pick-less branches
Date: Wed, 10 Apr 2024 21:20:43 +0000
Message-ID: <303211.r1992695442@nixpkgs.nixlore.dev>
In-Reply-To: <303211@nixpkgs.nixlore.dev>
References: <303211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303211#pullrequestreview-1992695442
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made #303192 but I'm not sure which way we should prefer.

Do we still need the condition L31?
