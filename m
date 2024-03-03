From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Sun, 03 Mar 2024 14:54:40 +0000
Message-ID: <285264.c1975188152@nixpkgs.nixlore.dev>
In-Reply-To: <285264@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#issuecomment-1975188152
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not like we hadn't such issues before and needed to introduce workarounds, I don't consider this something blocking for this PR.

I assume you're strictly talking about the applied patch and not about the fact that `lib` tests were broken before?
Anyways, the patch got merged upstream and released as ~2.20.5~ 2.20.4, so you may continue here I think.

However, I'm against declaring it stable just in case people are considering to do so now. @lheckemann and I managed to get a segfault in the debugger pretty quickly after starting to use that (bugreport for that will follow later).
