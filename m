From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 15:24:21 +0000
Message-ID: <417512.c2980815433@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2980815433
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Processed 40 PRs, made 133 API requests and downloaded 30 artifacts.

Not much at all :grin: 

> it's clear why we hit the limits with a run of 24h, which would be more than 2,5k requests.

So to test this PR, we need a larger run of multiple hours to "stress test" our bottlenecking.
