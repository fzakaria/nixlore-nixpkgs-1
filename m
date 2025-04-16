From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATES: remove the package request template
Date: Wed, 16 Apr 2025 14:53:08 +0000
Message-ID: <391926.c2809847090@nixpkgs.nixlore.dev>
In-Reply-To: <391926@nixpkgs.nixlore.dev>
References: <391926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391926#issuecomment-2809847090
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't help but to deeply and fundamentally disagree with this course of action. Removing this template means that multiple people might end up attempting to package the same application, and it also stifles the ability for people who are downstream consumers *but not developers themselves* from requesting an application. I have an extensive NixOS configuration, but I know nothing about how to actually Package an application. I wanted to request OCCT - They just released a Linux build. I can not do that, and I have no real place to ask for it any more. Someone mentioned Discourse, but that has a higher barrier of entry compared to the GitHub account that I already have, further discouraging making package requests - And ultimately *does not solve the issue mentioned above*. If a package request is made there and someone adds it but doesn't maintain it, now it's harder to track the whos whats and wheres. And I think it is also valuable to bring forward that a lot of software in nixpkgs that gets used by thousands of people was added exactly like this.

I personally believe this is a deeply flawed attempt to fix a problem that, Yes, exists, but should be tackled in a fundamentally different way. Do I know the correct answer? No, not really, but this isn't it.
