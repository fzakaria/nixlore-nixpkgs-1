From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: 4.2.0 -> 4.4.0
Date: Tue, 28 Nov 2023 10:00:34 +0000
Message-ID: <265651.c1829481355@nixpkgs.nixlore.dev>
In-Reply-To: <265651@nixpkgs.nixlore.dev>
References: <265651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265651#issuecomment-1829481355
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once [whitequark/libfx2#13](https://github.com/whitequark/libfx2/pull/13) is merged, I can bump that.

FYI, that PR isn't currently in a state I'm happy with wrt `-MF` changes (which I consider an upstream bug in sdcc), so it won't get merged in its current state.
