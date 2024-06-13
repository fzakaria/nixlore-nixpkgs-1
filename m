From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 16:23:34 +0000
Message-ID: <318511.c2166154720@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2166154720
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Iirc there's a word for this (grey/brown-out?), where you *temporarily* break something just to see what breaks downstream, but then revert it later, kind of like a warning shot. Doing this gives people downstream a clear signal that they really need to migrate/fix their stuff but also gives them time to do it. This approach is useful when it would be impossible to inform people of upcoming changes otherwise. Let's treat it as such a case.

> A real loss for the celebration of diversity and upholding our values of welcoming everyone.

That's a misleading way of framing this issue. From what I've seen, *everybody* here (and downstream!) wants to have good Unicode support all around, nobody is arguing against that. Instead, the reason for this change is because it's the best way to fix a problem for many users.

And from what I've seen, the only people not feeling welcome here right now are the ones that depend on software that can't handle Vicuña. But if there's anybody from e.g. Peru, I'd love to hear your thoughts. At least personally, I'm totally fine with everybody writing my home town as Zurich instead of Zürich :stuck_out_tongue:
