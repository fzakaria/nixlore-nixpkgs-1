From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.greenlet: 3.1.1 -> 3.2.1
Date: Sun, 27 Apr 2025 07:54:43 +0000
Message-ID: <401962.r2797501564@nixpkgs.nixlore.dev>
In-Reply-To: <401962@nixpkgs.nixlore.dev>
References: <401962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401962#pullrequestreview-2797501564
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`greenlet` does build with this. I found greenlet to be blocking scipy (discovered while reviewing #402053) and uvloop (discovered while reviewing #398352) on 3.14, this PR here is imo an important step in making 3.14 usable.

`mypy-extensions`, `pytest-mock` and `html5lib` are somewhat relevant and still need fixing for 3.14, but those are different PRs.

Diff here lgtm!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
