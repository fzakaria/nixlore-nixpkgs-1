From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libapparmor: fix cross
Date: Sat, 26 Apr 2025 13:56:13 +0000
Message-ID: <401980.r2796023164@nixpkgs.nixlore.dev>
In-Reply-To: <401980@nixpkgs.nixlore.dev>
References: <401980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401980#pullrequestreview-2796023164
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah damn it, you are right! I had cross tested, and didn't retest after some cleanup.
Seeing as this is fixing a regression, should this go into `staging` or `staging-next`?

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
