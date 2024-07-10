From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytorch-lightning: 2.2.5 -> 2.3.3
Date: Wed, 10 Jul 2024 19:09:44 +0000
Message-ID: <325921.c2221240838@nixpkgs.nixlore.dev>
In-Reply-To: <325921@nixpkgs.nixlore.dev>
References: <325921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325921#issuecomment-2221240838
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I wasn't immediately able to apply the patch to `release-24.05`, but it's possible that the relevant code wasn't included in the built package since we set `PACKAGE_NAME=pytorch` and build `pytorch_lightning` rather than `lightning`: https://github.com/Lightning-AI/pytorch-lightning/issues/20032#issuecomment-2215291429 .

Will investigate later.
