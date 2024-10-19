From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Sat, 19 Oct 2024 14:31:36 +0000
Message-ID: <349472.c2423922856@nixpkgs.nixlore.dev>
In-Reply-To: <349472@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#issuecomment-2423922856
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I fixed all the feedback I received.

In the end, after fixing the origin of the `torchbench` package based on your feedback, it turns out that `submitit` and `monkeytype` are not needed in it. I took the decision to leave them in the PR, they might be useful for someone else at some point.
