From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: fix runtime version detection error
Date: Sat, 28 Dec 2024 01:36:22 +0000
Message-ID: <368677.c2564131590@nixpkgs.nixlore.dev>
In-Reply-To: <368677@nixpkgs.nixlore.dev>
References: <368677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368677#issuecomment-2564131590
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, could you make it a real patch file beside the derivation that gets referenced, instead of inline.

I couldn't make it completely inline, but I made the main patch file inline, and then it replaces the `@tag@` with the current tag.
