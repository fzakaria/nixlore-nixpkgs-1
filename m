From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Tue, 01 Oct 2024 05:00:10 +0000
Message-ID: <336261.c2384790123@nixpkgs.nixlore.dev>
In-Reply-To: <336261@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#issuecomment-2384790123
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked on this a bunch, and a bit more is needed, but it's looking pretty good! I tested:
- That it correctly requests reviews: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/3
- (Big!) Support for setting people without write access as a code owner! https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/5
- Test that it doesn't request reviews when the base branch is wrong: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/6
