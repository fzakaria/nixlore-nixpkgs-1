From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.scx: init
Date: Sat, 26 Apr 2025 09:47:53 +0000
Message-ID: <401972.r2795872356@nixpkgs.nixlore.dev>
In-Reply-To: <401972@nixpkgs.nixlore.dev>
References: <401972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401972#pullrequestreview-2795872356
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's this actually testing? Just that scx.service starts up?

Would it be better to do a single test with specialisations, so switching scheduler is also tested, and so that we don't need to run 6 different VMs?
