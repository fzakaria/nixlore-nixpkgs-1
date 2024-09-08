From: "krostar" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.anything: remove custom logic for lists
Date: Sun, 08 Sep 2024 22:49:54 +0000
Message-ID: <340202.c2336850715@nixpkgs.nixlore.dev>
In-Reply-To: <340202@nixpkgs.nixlore.dev>
References: <340202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340202#issuecomment-2336850715
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your response.

I want to make sure I fully understand your position, so I’d like to separate a couple of aspects of this discussion:

- The anything type itself: I understand that types.anything can be misleading and that you generally advise against using it. I can see how this type might not align with the design values you envision for the module system.

- Improving anything type: Despite its issues, types.anything currently exists and is used in the ecosystem. My intent with this PR is to improve how it handles list merging with a small iteration, addressing what I perceive as an inconsistency, without a complete redesign.
 
The goal is not to promote types.anything, nor to redesign it, but to make its existing behavior more consistent and less surprising.

I understand you don't like the change in this PR, but are you primarily against the specific change I’m proposing, or is your concern more about the existence, use, and development of types.anything in general?

I want to make sure we’re addressing the right issues here and not conflating concerns about the type itself with concerns about the proposed change.
