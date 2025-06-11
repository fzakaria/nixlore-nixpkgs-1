From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] no-broken-symlinks: fail on links to /build
Date: Wed, 11 Jun 2025 20:24:00 +0000
Message-ID: <411775.c2964051225@nixpkgs.nixlore.dev>
In-Reply-To: <411775@nixpkgs.nixlore.dev>
References: <411775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411775#issuecomment-2964051225
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to update the doc/release notes to indicate that it checks TMPDIR rather than just /build, and a note that the build dir is typically (Always? Not sure!) rooted at TMPDIR?

Thanks for having a look!

I've tried wording something, let me know if it doesn't look clear
