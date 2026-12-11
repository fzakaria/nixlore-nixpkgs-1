From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-sbx: missing llmman binary next to .sbx-wrapped
Date: Fri, 11 Dec 2026 15:10:50 +0000
Message-ID: <600845.c7624834953@nixpkgs.nixlore.dev>
In-Reply-To: <600845@nixpkgs.nixlore.dev>
References: <600845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600845#issuecomment-7624834953
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [it's time](https://github.com/NixOS/nixpkgs/pull/586012#pullrequestreview-5848868743).

It doesn't look like [llmman](https://github.com/llmmanorg/llmman) is packaged in nixpkgs; if that's something you could work on that would be great since I don't have the hardware to test local models (so I wouldn't feel comfortable maintaining it myself). After that's done I think we just need to symlink llmman -- the MacOS build includes an llmman binary which works by just copying it so we can do the same with a nixpkgs-built llmman.
