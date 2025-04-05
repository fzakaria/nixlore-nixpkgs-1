From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [broken] livekit-libwebrtc: m114 -> 125-unstable-2025-03-24
Date: Sat, 05 Apr 2025 11:29:21 +0000
Message-ID: <396016.c2780673536@nixpkgs.nixlore.dev>
In-Reply-To: <396016@nixpkgs.nixlore.dev>
References: <396016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396016#issuecomment-2780673536
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was this closed?

I cloned nixpkgs on a different laptop to replace the vendored patch with a `fetchpatch`, but I did it with `--depth=1`, so when I force pushed, the resulting branch had no common history with `master` and github closed this

I just messed up. I'll make a new PR because I can't reopen this one for some reason
