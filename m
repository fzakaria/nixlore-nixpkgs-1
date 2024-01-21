From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: relocate proprietary-compiler-specific material
Date: Sun, 21 Jan 2024 13:44:32 +0000
Message-ID: <282220.c1902634102@nixpkgs.nixlore.dev>
In-Reply-To: <282220@nixpkgs.nixlore.dev>
References: <282220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282220#issuecomment-1902634102
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs You need to tone done your commit messages and start communicating with others, continued collaboration really isn't going to work any other way. In your commit messages, please stick to the technical details, and stop the finger pointing already. It doesn't make for a healthy community.

Now I understand that cc-wrapper is a crucial part of nixpkgs that, for which incoming changes need proper review, but no such thing happened on the other PR for close to a month. I don't think people should strictly "own" some code in nixpkgs, when they can't guarantee that review decisions are made in a timely fashion. This would ultimately block progress and prevent onboarding of new people to that section of the code.

And finally In self-merging this change, you made the perfect case for why review is necessary.

Adam, the way you communicate here needs to change now!

// This message was written in my role as a member of the moderation team
