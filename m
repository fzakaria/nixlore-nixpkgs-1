From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 9.0.0 -> 9.0.1, forgejo-lts: 7.0.9 -> 7.0.10
Date: Mon, 28 Oct 2024 17:29:10 +0000
Message-ID: <351929.c2442204709@nixpkgs.nixlore.dev>
In-Reply-To: <351929@nixpkgs.nixlore.dev>
References: <351929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351929#issuecomment-2442204709
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't open multiple PRs for bumping `forgejo` and `forgejo-lts` if they were released in sync. Group them instead, just like you did in #340151 and #338212.

Also, please don't open a backport PR before the unstable/master PR has been merged.

This really shouldn't have been 3 PRs:
- #351929
- #351930
- #351932
