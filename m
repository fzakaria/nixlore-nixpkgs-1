From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.30.2 -> 1.31.0
Date: Thu, 22 Aug 2024 13:42:47 +0000
Message-ID: <334417.c2304709379@nixpkgs.nixlore.dev>
In-Reply-To: <334417@nixpkgs.nixlore.dev>
References: <334417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334417#issuecomment-2304709379
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Long discussion about what the NixOS tests should and should not cover postponed for now 😛 we can take it out-of-band if you want, when you come back, but tldr; while I agree that it would be nice with some "static" feature-gates for testing, I believe the most pragmatic approach right now is too just remove the AppArmor gate from the test, to unblock this PR.

I'll let others tie break 🙂
