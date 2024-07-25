From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Thu, 25 Jul 2024 18:58:10 +0000
Message-ID: <274161.c2251201559@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2251201559
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to take another approach with this PR, @pbsds: Instead of replacing the hash-bang just the `exec perl` is replaced.

I've built a recent master commit (1afb04e9977371c5a6f043a039ad829ed5e5c33d) on x86_64-linux and this PR branch, both show the same packages that failed to build (see previous `nixpkgs-review` comment).

At this point I'd like to believe that these failures are unrelated to this PR.

Can you verify/double-check this and give this PR another review, please?
