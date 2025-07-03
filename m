From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add openssh to PATH, refactor
Date: Thu, 03 Jul 2025 20:48:04 +0000
Message-ID: <422189.c3033597653@nixpkgs.nixlore.dev>
In-Reply-To: <422189@nixpkgs.nixlore.dev>
References: <422189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422189#issuecomment-3033597653
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `error: derivation '/nix/store/wrclxlf1kvk0vm1h2q1r0q436fw77dvh-restique-unstable-2022-11-29.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'`. I think you need to set `sandbox=relaxed` in `nix.conf`.
