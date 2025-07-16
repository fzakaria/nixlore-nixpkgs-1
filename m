From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Wed, 16 Jul 2025 07:34:46 +0000
Message-ID: <424105.c3077350091@nixpkgs.nixlore.dev>
In-Reply-To: <424105@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#issuecomment-3077350091
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thank you to everyone who took the time to review this PR and for all your constructive comments.

I should point out that my PR is an effort to improve the Java situation in nixpkgs/nixos.
It was following a discussion about Java tools I had with @Drupol then I initiated this PR.

 1. Because it allows us to have reproducible builds without requiring a binary.
 2. Because the current Java situation is problematic, and I think this PR is a good way to improve it.
 (I'm not saying this to defend my PR, but rather in relation to the current Java situation.)
 3. This PR is also not intended to replace -bin. I think that as it stands, we can have both, although I would prefer a build version for its reproducibility.

I'm going to maintain this build whether it's accepted or not, for various reasons, some professional, others because I believe it's also a long-term necessity.
But I also wouldn't have proposed this if I wasn't ready to maintain it.

And I will respect the community's decision as usual.
And if this PR is rejected, I give permission to close it.

Best Regards
