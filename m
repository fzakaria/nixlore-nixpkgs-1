From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tracerite: 1.1.1 -> 1.1.3
Date: Fri, 27 Jun 2025 13:01:59 +0000
Message-ID: <420512.c3013007752@nixpkgs.nixlore.dev>
In-Reply-To: <420512@nixpkgs.nixlore.dev>
References: <420512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420512#issuecomment-3013007752
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will test this when I have time. In the meantime, I will note that the full changelog is https://github.com/sanic-org/tracerite/compare/v1.1.1...v1.1.3 — they had to make a quick patch because of a regression introduced in v1.1.2 regarding parenthesized exceptions.

Also, a change in v1.1.2 makes it so we no longer need `setuptools` in our dependencies, because it uses the built-in `importlib` instead. Should I make that change in this PR or a follow-up PR?
