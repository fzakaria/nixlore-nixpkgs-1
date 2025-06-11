From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix darwin build
Date: Wed, 11 Jun 2025 11:12:10 +0000
Message-ID: <415823.c2962274099@nixpkgs.nixlore.dev>
In-Reply-To: <415823@nixpkgs.nixlore.dev>
References: <415823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415823#issuecomment-2962274099
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @nstrelow for testing.

Eval where it broke for darwin on hydra: https://hydra.nixos.org/eval/1815975?filter=telegram-desktop&compare=1815870&full=#tabs-inputs

Diff: https://hydra.nixos.org/api/scmdiff?uri=https%3A%2F%2Fgithub.com%2Fnixos%2Fnixpkgs.git&type=git&rev1=6ad174a6dc07c7742fc64005265addf87ad08615&rev2=cdc68935eba9f86d155585fdf6f17af6824f38ac&branch=

Indeed my commit is in there. Sorry for that.
