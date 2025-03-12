From: "joyfulcat" <joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Wed, 12 Mar 2025 16:50:04 +0000
Message-ID: <388679.c2718513442@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#issuecomment-2718513442
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt, I have opened an issue, [BrowserWorks/Waterfox/issues/3713](https://github.com/BrowserWorks/Waterfox/issues/3713), regarding RLBox being disabled, hopefully we can get this clarified.

Update: The author responded, I’ll quote his reply here for better visibility:

> Hi!
>
> There was a bug being triggered (probably a combo of incorrect LLVM versions between Rust and Clang), where at the final link stage of a PGO build, it would fail with it enabled.
>
> It was a temp workaround and next versions should have it re-enabled.

This seems fine to me.
