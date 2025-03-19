From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fix aarch64-linux test failures
Date: Wed, 19 Mar 2025 09:45:02 +0000
Message-ID: <391150.c2735951964@nixpkgs.nixlore.dev>
In-Reply-To: <391150@nixpkgs.nixlore.dev>
References: <391150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391150#issuecomment-2735951964
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also try cherry-picking https://github.com/fish-shell/fish-shell/commit/1d78c8bd4295262a3118f478e6b3a7c7536fa282 which seems like it may fix the issue.

Do we have a quick way to reproduce the issue so that we can test if that commit fixes the issue?
