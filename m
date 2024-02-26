From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Allow streaming layered containers with non-root Nix store
Date: Mon, 26 Feb 2024 10:43:51 +0000
Message-ID: <282886.rc1502397150@nixpkgs.nixlore.dev>
In-Reply-To: <282886.patch.4733b52c6ba4@nixpkgs.nixlore.dev>
References: <282886@nixpkgs.nixlore.dev> <282886.patch.4733b52c6ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282886#discussion_r1502397150
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix

This looks kinda ok, but it seems that we still need a test and/or assertion that checks file ownership.
