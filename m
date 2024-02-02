From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg_turbo: Add mingw support
Date: Fri, 02 Feb 2024 16:52:38 +0000
Message-ID: <285604.c1924263797@nixpkgs.nixlore.dev>
In-Reply-To: <285604@nixpkgs.nixlore.dev>
References: <285604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285604#issuecomment-1924263797
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR went to staging because it has too many rebuilds to land on master, so we certainly can't cherry-pick it for the same reason. The patches aren't the same for `libjpeg_turbo` 3.0.2 and 2.1.5.1, either.

Instead, if #285661, of which you are a co-author, passes the reviews and lands on staging, I think we can just close this PR and wait two or three weeks (or probably one, if you create PRs against staging-next).
