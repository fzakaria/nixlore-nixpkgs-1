From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{plotly,chart-studio}: fixes
Date: Sat, 12 Jul 2025 18:40:44 +0000
Message-ID: <421308.c3065957795@nixpkgs.nixlore.dev>
In-Reply-To: <421308@nixpkgs.nixlore.dev>
References: <421308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421308#issuecomment-3065957795
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally, failing tests should be reported upstream

I agree and generally file when:
1. It's not our bug (sandbox, dependency override causing an issue, etc.)
2. There's enough data to either 1) show a cause and/or 2) it's reproducible.

The catch here is that when Darwin builds break on our infrastructure there's a good change it's the sandbox. Fortunately, testing with sandbox {on,relaxed,off} is usually enough to locate a cause.
