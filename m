From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 18 Jun 2025 20:20:20 +0000
Message-ID: <388463.c2985582064@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2985582064
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry I wasn't able to review in more detail before, I know it's not fun to deal with multiple rounds of review.

> Most of my comments are minor and could be ignored if you have a different opinion. Some are also more questions than feedback.

No worries - we're all doing this in our free time and I'm very happy with the feedback, this is my first major nixpkgs PR and there's still lots of room for me to improve :)

> In particular I'm curious about the pattern of passing all of a particular package's package-args through to the underlying generic.nix package; as I don't understand what this is for.

it wasn't for any particular reason, I was trying to implement the chained `callPackage`s and this approach worked

regarding your feedback on the actual Dovecot package & the modules (I wrote it in the review comment but I'll mention it here too for visibility): I'd like to keep this PR focused on the Dovecot update and address the package-specific feedback in (a) follow-up PR(s) if that's ok with you - there's already plenty to review here
