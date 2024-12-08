From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop setting $PAGER by default
Date: Sun, 08 Dec 2024 21:28:00 +0000
Message-ID: <361613.c2526389688@nixpkgs.nixlore.dev>
In-Reply-To: <361613@nixpkgs.nixlore.dev>
References: <361613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361613#issuecomment-2526389688
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, my issue with the entire premise of this issue is that all the examples that demonstrate setting `PAGER` would be a bad idea, come from Jujutsu. I'm not discrediting the concerns entirely (as a Jujutsu user myself), but if this is something worth fixing *globally* then we oughta have more examples of programs that don't play nice when `PAGER` is set to a default value.

In other words: in terms of interpreting what `PAGER` should do, who is more correct — Jujutsu, or NixOS? We need more data points into both approaches in order to get anything meaningful from this discussion. It could be that Jujutsu is just a one-off edge case, after all.
