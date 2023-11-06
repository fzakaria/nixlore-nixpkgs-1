From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.parity70: mark non-free
Date: Mon, 06 Nov 2023 23:13:48 +0000
Message-ID: <265873.c1797011813@nixpkgs.nixlore.dev>
In-Reply-To: <265873@nixpkgs.nixlore.dev>
References: <265873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265873#issuecomment-1797011813
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR to explicitly mark it as redistributable.

I've never known us to intentionally mark a license as free that violates the DFSG before, and I really think we should avoid setting that precedent.  Debian gives a lot of time and attention to their license reviews, and we generally don't.  Do we really want to take on that task for ourselves, rather than deferring it to the experts?
