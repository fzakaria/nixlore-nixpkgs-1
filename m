From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] python312Packages.celery: disable flaky test
Date: Sun, 10 Nov 2024 18:24:34 +0000
Message-ID: <354728.r2425822563@nixpkgs.nixlore.dev>
In-Reply-To: <354728@nixpkgs.nixlore.dev>
References: <354728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354728#pullrequestreview-2425822563
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The 1.5 -> 1.7 upgrade has two potentially breaking changes for imap-tools, but by reading through the changelog I *think* this should be fine as the one breakage is only applicable for 1.6->1.7 and the other one is AFAICT actually harmless to older applications. YMMV.

Reviewed-by: ctheune <ctheune@users.noreply.github.com>
