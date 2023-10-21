From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sat, 21 Oct 2023 09:59:11 +0000
Message-ID: <262188.r1691223487@nixpkgs.nixlore.dev>
In-Reply-To: <262188@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#pullrequestreview-1691223487
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the patch!

While the solutions may be non-ideal, the Flutter developers seem bent on making an immutable SDK directory as hard to maintain as possible. I'm not sure that there are any better solutions to be found.

I've added some minor comments and suggestions.

I also think that the PR and commit titles could do with some improvement. Maybe mention that this fixes building for Android in particular?

This is also [failing the editor configuration test](https://github.com/NixOS/nixpkgs/actions/runs/6582771674/job/17884770283). Please make sure you're using a formatter.
