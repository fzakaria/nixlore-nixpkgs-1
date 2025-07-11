From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{plotly,chart-studio}: fixes
Date: Fri, 11 Jul 2025 22:51:21 +0000
Message-ID: <421308.c3064113295@nixpkgs.nixlore.dev>
In-Reply-To: <421308@nixpkgs.nixlore.dev>
References: <421308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421308#issuecomment-3064113295
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both prerequisite PRs seem to be merged, and the wandb test failure seems to be unrelated. The segfaults are weird though. Should be good to undraft?

Running `nixpkgs-review` now. I know that downstream `optuna-dashboard` is broken, and downstream `wandb` is getting a few more test fixes. I can drop PRs for those both after this one.

Barring any big mess, we're likely good to go. I've just rebased over `master` to prevent any merge issues.

Then it's on to #420628 and finally merging #409698
