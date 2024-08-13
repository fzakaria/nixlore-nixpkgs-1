From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-semver-checks: 0.33.0 -> 0.33.0-unstable-2024-08-04
Date: Tue, 13 Aug 2024 19:26:54 +0000
Message-ID: <334394.c2286977405@nixpkgs.nixlore.dev>
In-Reply-To: <334394@nixpkgs.nixlore.dev>
References: <334394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334394#issuecomment-2286977405
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We package plenty of prereleases and this package is about to be broken on `master`. @matthiasbeyer if you’re unwilling to consider bumping to a Git revision temporarily, would you be able to do the work to backport the Rust 1.80 fixes?
