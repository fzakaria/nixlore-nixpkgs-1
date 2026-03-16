From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add PAM support to SLURM
Date: Mon, 16 Mar 2026 07:06:01 +0000
Message-ID: <384285.c4065553869@nixpkgs.nixlore.dev>
In-Reply-To: <384285@nixpkgs.nixlore.dev>
References: <384285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384285#issuecomment-4065553869
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running the `aarch64` tests locally on `x86_64` I stumble onto https://github.com/NixOS/nixpkgs/issues/399245, unsure if this can be worked around in the tests or if one should just accept the local qemu failures. Note that darwin isn't a supported slurm platform, as such this PR has passed all required checks and is ready for merge.
