From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: don't repeat the keep_going argument
Date: Sat, 30 Nov 2024 11:03:14 +0000
Message-ID: <360287.r2470886667@nixpkgs.nixlore.dev>
In-Reply-To: <360287@nixpkgs.nixlore.dev>
References: <360287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360287#pullrequestreview-2470886667
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change looks fair. While it is kind like breaking the behavior vs the old `nixos-rebuild` (where it passed `--keep-going` flag for anything that was not the `boot` or `switch` actions), at least it is more consistent since we already have the `--keep-going` flag.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
