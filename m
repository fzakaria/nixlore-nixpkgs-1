From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Sun, 27 Apr 2025 08:07:35 +0000
Message-ID: <401821.c2833288589@nixpkgs.nixlore.dev>
In-Reply-To: <401821@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#issuecomment-2833288589
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reasons for an RFC for this are very clear. You are fundamentally changing the promises made by an entire community. This cannot be something that just gets done on a whim in a nixpkgs PR like this. *I could* approve and merge it with no other input, which I shouldn't be able to do. You are trying to affect how the entire support community views their roles and responsibilities with respect to nixpkgs.

I worry that you'll argue that this merely clarifies the already-existing concepts and status quo. It doesn't. This PR does indeed change my expectation of support from the nixpkgs project at a broad scope. I believe @emilazy has already explained why this is true; RFC46 provides specific and reasonable understanding of things. Even if this PR also provided good understanding (which it doesn't), *it would still differ from RFC46*.

Regardless of my feelings on those differences, the fact is that you are touching on a critical subject common to a broad range of nixpkgs supporters. This is plainly obvious. Whether you're right or not matters very little; the broad scope of such a change requires broad commentary. That's why we have RFCs.
