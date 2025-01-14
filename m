From: "stevelr" <stevelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: fix startup failure
Date: Tue, 14 Jan 2025 02:40:04 +0000
Message-ID: <362218.c2588764429@nixpkgs.nixlore.dev>
In-Reply-To: <362218@nixpkgs.nixlore.dev>
References: <362218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362218#issuecomment-2588764429
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a unit test but it passes. I did some more investigation and was not able (within budgeted time) to isolate a specific factor that distinguished my setup from the test, other than what is mentioned above. The strongest evidence that the problem is unique to my setup and not a general problem is that no one else has run into this issue yet. I'll defer to the evidence and close this PR.
