From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] webcord{,-vencord}: move to pkgs/by-name, format with nixfmt, fixes for update scripts
Date: Sat, 04 May 2024 16:28:19 +0000
Message-ID: <308993.r2039497941@nixpkgs.nixlore.dev>
In-Reply-To: <308993@nixpkgs.nixlore.dev>
References: <308993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308993#pullrequestreview-2039497941
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I didn't know that we're using the new formatter in nixpkgs now, nor that we can include a package in `all-packages.nix` even if it's stored in by-name.

Main thing I wonder is if the bot that makes PRs off of update scripts will get messed up if the new electron version isn't in nixpkgs? I assume it'd just fail to build but still make the PR though.
