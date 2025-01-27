From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jax: fix build on Darwin
Date: Mon, 27 Jan 2025 03:01:27 +0000
Message-ID: <376874.c2614765760@nixpkgs.nixlore.dev>
In-Reply-To: <376874@nixpkgs.nixlore.dev>
References: <376874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376874#issuecomment-2614765760
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it's building now. any objections to merging?

> FWIW jax builds are not stable on darwin, so I'm not surprised it failed (even with this fix). I have to run it a bunch of times to pass (regardless of this patch, tests seem to stuck at 98% execution for a long time, hogging all the memory). There's definitely more work on jax for darwin.

hmm do you have any other info about these failures? are they oom killed?
