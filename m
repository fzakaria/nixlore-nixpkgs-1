From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Mon, 25 Nov 2024 09:34:50 +0000
Message-ID: <352277.c2497416188@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2497416188
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented my proposal in https://github.com/PerchunPak/nixpkgs/commit/5ebf597df41988d52259fb2f22973388862029fd (`# ignore` means we need an option to ignore some modules from require check), which caught additional ~200 failures (including #358924). Though this PR is good enough, we can continue improving it later if you don't want to work on this rn (just add my general changes of `neovim-require-check-hook.sh` and `overrides.nix` from that commit to here)
