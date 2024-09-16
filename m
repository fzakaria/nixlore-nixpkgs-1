From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Mon, 16 Sep 2024 21:31:33 +0000
Message-ID: <342072.c2354065355@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#issuecomment-2354065355
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently running the same performance measurements on my workstation, on an isolated (physical) core to minimize measurement noise

I'm seeing < 0.5% variation in `cpuTime`, so this should be good to go after a quick rebase.
I'll take the opportunity to kick out the latest optimizations I did, as they seem like a poor tradeoff vs. maintainability
