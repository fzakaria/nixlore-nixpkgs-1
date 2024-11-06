From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't call a program `log`
Date: Wed, 06 Nov 2024 19:56:02 +0000
Message-ID: <354057.c2460653440@nixpkgs.nixlore.dev>
In-Reply-To: <354057@nixpkgs.nixlore.dev>
References: <354057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354057#issuecomment-2460653440
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should towards a situation where rules are either tested and documented, or removed if they're not needed anymore.
While I haven't done any work on `buildEnv`, this rule seems like it could perhaps be retired, but please make an effort to ensure that's the case.
Before removing it, make it emit a warning, as it is important context for a possible later collision.
