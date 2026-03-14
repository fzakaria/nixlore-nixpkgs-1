From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add PAM support to SLURM
Date: Sat, 14 Mar 2026 15:07:04 +0000
Message-ID: <384285.c4060690025@nixpkgs.nixlore.dev>
In-Reply-To: <384285@nixpkgs.nixlore.dev>
References: <384285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384285#issuecomment-4060690025
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a couple of PAM regression tests to  `nixosTests.slurm-pam`. I also updated the regular Slurm tests be slightly more robust with regard to cluster state. They're all successful (ran `for t in slurm slurm-pam;do nix build ".#nixosTests.${t}"; done` until success during development).
