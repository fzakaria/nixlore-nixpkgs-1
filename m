From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Tue, 23 Jan 2024 21:30:17 +0000
Message-ID: <282034.r1839972038@nixpkgs.nixlore.dev>
In-Reply-To: <282034@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#pullrequestreview-1839972038
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `nixpkgs-review` takes too long, `nixosTests.slurm` is green. I hope we can remove both `remove-reference-to` and `wrapProgram` eventually, but this is good enough for the unstable channel now

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
