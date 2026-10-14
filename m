From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Wed, 14 Oct 2026 11:37:44 +0000
Message-ID: <399775.r5517158772@nixpkgs.nixlore.dev>
In-Reply-To: <399775@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#pullrequestreview-5517158772
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested hyperfine, ripgrep, uv, tokei, wezterm, typst, niri, cosmic-edit and lapce. All produce the same hashes as before. That covers the v3 and v4 lockfiles.

LGMT with minor comments
