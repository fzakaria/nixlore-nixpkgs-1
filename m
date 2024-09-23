From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add script to automatically update nix-fallback-paths
Date: Mon, 23 Sep 2024 11:35:29 +0000
Message-ID: <343657.c2367950609@nixpkgs.nixlore.dev>
In-Reply-To: <343657@nixpkgs.nixlore.dev>
References: <343657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343657#issuecomment-2367950609
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure I understand the use case. The only reason for updating `nix-fallback-paths` is when there is a new release, and those all include a `fallback-paths.nix` file.

If the issue is that not everybody can run the release script, then that's what we should fix - we shouldn't have multiple divergent release processes. (If I understand this PR correctly, it would result in releases that are tagged in Git but that don't exist on https://releases.nixos.org/ and wouldn't appear on the Nix download page.)
