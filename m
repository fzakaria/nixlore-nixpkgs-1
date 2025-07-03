From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.05] bruno: 2.2.0 -> 2.6.1, fix version in side bar and about page (2nd attempt)
Date: Thu, 03 Jul 2025 18:01:59 +0000
Message-ID: <421577.c3033110866@nixpkgs.nixlore.dev>
In-Reply-To: <421577@nixpkgs.nixlore.dev>
References: <421577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421577#issuecomment-3033110866
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm tempted to merge but since the whole point of the 2nd attempt PR was to get CI to go green, I'll wait a bit longer for the remaining queued Darwin checks.

FYI one of the failed CI runs is https://github.com/NixOS/nixpkgs/actions/runs/15932434972/job/44952427136?pr=420164, and there were some skipped. It's also weird that there are 28 checks on this (and most PRs), but there are 62 on that broken PR

Feel free to wait for the darwin checks though, no need to hurry :)
