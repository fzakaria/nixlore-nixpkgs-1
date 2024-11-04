From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Mon, 04 Nov 2024 03:24:25 +0000
Message-ID: <342570.c2453760951@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-2453760951
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think a separate output is okay, since derivative works must include at least a pointer to the licence text and in many cases must include the licence text verbatim, and the whole point of outputs is that they are distributed separately and can be downloaded in isolation. The best option is probably for multiple‐output packages to grow a `license` output that is symlinked into every other output. Hopefully we could share licence text between packages, but distinct copyright notices will have to be preserved. There are probably SPDX standards that we could profitably use for this.
