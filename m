From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Mon, 18 Dec 2023 01:13:46 +0000
Message-ID: <271797.c1859378897@nixpkgs.nixlore.dev>
In-Reply-To: <271797@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#issuecomment-1859378897
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @infinisil @Ericson2314 

Am I right in thinking that the primary purpose of this section is to help the reader understand: "under what conditions do I *need* to define propagated dependencies explicitly (given how Nix is designed today)?".

If so, I am not convinced that the diagram is useful. It does nothing more than reproduce a definition of dependency propagation, where the main point of confusion (for me) was due to wording, so that I messed up the directionality of my arrows. 

Instead, I am inclined to think that the text that lead to the confusion can be replaced with something more symbolic (some Nix-like pseudo-code would be good enough) and easier to interpret: if the sore does not exist, then a cure is not needed.

I'm also quite partial to @Ericson2314 's statement of not liking the concept of dependency propagation as presented (due to aesthetic biases, rather than technical expertise). Nor do I like how much of an excuse the rest of the docs make for "living with the mistakes of the past" when it comes to the definition of `target`, `host`, `build`. But all of this is probably quite hard to change? So for now, can we figure out how to move forward on this PR? Three choices:

1. I can close the PR, as I am not convinced of its usefulness anymore. We can then ignore this can of worms for now, and focus on more important things.

2. I can create instead a pseudo-code-ish thing illustrating how a propagated dependency is likely to come about. I think however, that this needs to be accompanied by a clarification on : https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1414918783

3. I can update the diagram with `foo`, `bar` etc. (Personally, my mind tends to blank out when it starts seeing `foo`, `bar`, etc; on the other hand, seeing clean, short symbols gives me hope I can parse what's going on.) And then....I am not sure.

Let me know which one of the three you all prefer, and I'll execute ion it ASAP.
