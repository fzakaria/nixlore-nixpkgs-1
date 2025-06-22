From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: signal-desktop
Date: Sun, 22 Jun 2025 12:19:03 +0000
Message-ID: <418971.c2994160578@nixpkgs.nixlore.dev>
In-Reply-To: <418971@nixpkgs.nixlore.dev>
References: <418971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418971#issuecomment-2994160578
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by release-25.05 having an older version of `gn`. @emilylange could we backport https://github.com/NixOS/nixpkgs/pull/403859 or should I add a `signal-desktop` specific override similar to `gnChromium`?
