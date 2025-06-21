From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridge: fix build error after meson update
Date: Sat, 21 Jun 2025 11:28:34 +0000
Message-ID: <418702.r2947740810@nixpkgs.nixlore.dev>
In-Reply-To: <418702@nixpkgs.nixlore.dev>
References: <418702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418702#pullrequestreview-2947740810
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks @ilya-epifanov! I was going to recommend using `fetchpatch2`, but it looks like the patch doesn't apply without manually resolving the conflicts, so this looks good to me!

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
