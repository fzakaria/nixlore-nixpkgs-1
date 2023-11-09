From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker: 1.0.3 -> 1.0.5
Date: Thu, 09 Nov 2023 14:44:49 +0000
Message-ID: <266462.c1803966583@nixpkgs.nixlore.dev>
In-Reply-To: <266462@nixpkgs.nixlore.dev>
References: <266462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266462#issuecomment-1803966583
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds like breaking changes. Too late for NixOS 23.11.

It is semver breaking, but only in the most minor ways (they're removing things that have been deprecated since 1.0.0).

Also, unless I'm mistaken targeting `master` for breaking changes is fine.
