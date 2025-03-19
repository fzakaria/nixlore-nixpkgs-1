From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.45 -> 0.4.47
Date: Wed, 19 Mar 2025 21:07:06 +0000
Message-ID: <389360.c2738114478@nixpkgs.nixlore.dev>
In-Reply-To: <389360@nixpkgs.nixlore.dev>
References: <389360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389360#issuecomment-2738114478
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All 2 are pre-existing failures on `master`:
- `nixStatic`: https://hydra.nixos.org/job/nixpkgs/trunk/nixStatic.x86_64-linux/all
- `zon2nix`: https://hydra.nixos.org/job/nixpkgs/trunk/zon2nix.x86_64-linux/all

Both are broken since Dec 2024.
