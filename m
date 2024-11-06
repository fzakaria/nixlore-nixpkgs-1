From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Fix cross for most versions
Date: Wed, 06 Nov 2024 15:54:38 +0000
Message-ID: <353952.r2418732782@nixpkgs.nixlore.dev>
In-Reply-To: <353952@nixpkgs.nixlore.dev>
References: <353952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353952#pullrequestreview-2418732782
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code looks clean, thank the recent refactor for making this clean of a diff possible.

~~Tentative approve while my server is building. I don't have cross compiling checks currently, but at minimum I can check that x86 builds properly.~~ Server built the packages just fine. Fix the cross build failure and this is good to merge.

Reviewed-by: Infinidoge <Infinidoge@users.noreply.github.com>
