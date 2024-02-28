From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on `isInOldestRelease`
Date: Wed, 28 Feb 2024 23:15:47 +0000
Message-ID: <291939.c1970076805@nixpkgs.nixlore.dev>
In-Reply-To: <291939@nixpkgs.nixlore.dev>
References: <291939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291939#issuecomment-1970076805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or we could make a proper high-level interface: `mkDeprecationCycle { introducedIn = <upcoming release>; message = ...; }` which can return attributes like `warns` (bool), and `addMessage`, which can warn and/or throw.

Something like that would be much better imo. This very much reminds me of my old [RFC 33](https://github.com/NixOS/rfcs/pull/33), though I'm not sure if it took this into account.

I don't think this is high-priority issue, but let's leave it open to track `isInOldestRelease` interface improvements
