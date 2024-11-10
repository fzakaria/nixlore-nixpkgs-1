From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: block on `aarch64` on `*-darwin` channels
Date: Sun, 10 Nov 2024 14:15:45 +0000
Message-ID: <262038.r2425772763@nixpkgs.nixlore.dev>
In-Reply-To: <262038@nixpkgs.nixlore.dev>
References: <262038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262038#pullrequestreview-2425772763
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:heavy_check_mark: `release.nix`'s `darwin-tested.constituents` evaluates successfully.

Nixpkgs 24.05 already [declared](https://nixos.org/manual/nixpkgs/stable/#chap-platform-support) that `aarch64-darwin` receives better support than its intel counterpart, so this PR merely catches up with that reality.

Reviewed-by: roberth <roberth@users.noreply.github.com>
