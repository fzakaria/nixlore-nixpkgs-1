From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Fri, 06 Feb 2026 04:11:58 +0000
Message-ID: <410741.c3857854457@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3857854457
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a further data point, Ghostty has recently adopted the "second edition" of our [AI policy](https://github.com/ghostty-org/ghostty/blob/3cc01155bf3c903d533e6896aa378e36357bd278/AI_POLICY.md) which was far stricter than the one we had prior, which turned out to be a bit too lenient for the fully unsupervised agent-driven workflows that lazy, irresponsible people tout as the "future of programming". (We had somewhat more optimistically assumed that there's at least somebody who's still interacting with LLMs. That no longer seems to be the case as agents can just... do whatever they want on their own devices apparently?) Thus we have to now target individuals who purposefully waste other people's time.

TL;DR Blanket ban on all LLM contributions unless they actively address an open issue (i.e. no drive-by contribution that just adds an entire subsystem to the codebase without a single second thought), and LLM-driven discussions/human interactions are also banned. We're also experimenting with a [vouch/denouncement system](https://github.com/ghostty-org/ghostty/pull/10559) that would allow trusted contributors to maybe sidestep some of these restrictions, and shun those who only know how to talk to Claude Code and nothing else.

Some of these are somewhat specific to Ghostty — especially the rule to use discussions instead of issues — but I think it's still valuable as a policy that's blocked much more bad-faith, low-effort slop (an example of which would be https://github.com/ghostty-org/ghostty/pull/10588) that simply did not occur pre-LLM. 

For Nixpkgs though one could make the case that the skills required in Nixpkgs — knowledge of the Nix language, field research, conforming to existing packaging practice, etc. — do not benefit from LLMs, but at this point we should acknowledge that it's fully impossible in The Big 2026 to demand certain people to give up LLMs entirely; they will instead just conceal the fact LLMs are in the loop. I know plenty of friends who aren't that confident in their English and tried to ask LLMs to generate PR descriptions and comments for them, but then they just sound like those LLMs and rather unfortunately not themselves. A policy helps to make the unavoidable more visible, more structured and ultimately more regulated so that *should* someone use LLMs they are at least incentivized to do it correctly instead of trying to cover that fact up.
