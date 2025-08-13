From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Wed, 13 Aug 2025 19:12:56 +0000
Message-ID: <425219.c3185176746@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3185176746
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay getting back to this; I wanted to get it updated before I took some vacation, but it ended up having to wait for me to get back.

Anyway! I've got the approach I was talking about in the previous comment, converting `uv.lock` into `fetchurl`s, working.

This PR builds a working anki for me, and since I don't have any FODs anymore, I don't think it should break over time like the last attempt.

I've marked the PR as ready for review since I'm optimistic this one's reasonable, though it's quite plausible there's some extra unneeded steps in there now.

I think the remaining unknowns for me are macOS and arm64.
I'd appreciate if anyone with a macbook handy can check if this works for them!
