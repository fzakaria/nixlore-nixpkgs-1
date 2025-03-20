From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] paretosecurity: 0.0.87 -> 0.0.88
Date: Thu, 20 Mar 2025 13:19:43 +0000
Message-ID: <391552.c2740436410@nixpkgs.nixlore.dev>
In-Reply-To: <391552@nixpkgs.nixlore.dev>
References: <391552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391552#issuecomment-2740436410
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The https://github.com/NixOS/nixpkgs/pull/391552/checks?check_run_id=39106541237 failure in `aarch64-linux` is a flaky tests that passes if retried. The cause is this: https://github.com/pterm/pterm/issues/626
