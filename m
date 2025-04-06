From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] framework-plymouth: init at 0-unstable-2021-12-20
Date: Sun, 06 Apr 2025 05:11:46 +0000
Message-ID: <396483.c2781224956@nixpkgs.nixlore.dev>
In-Reply-To: <396483@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483#issuecomment-2781224956
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs! I'm concerned that we're adding a theme that was last updated in 2021 and seems to need quite a few changes through `sed` substitutions in the build script. Are you sure that it's a good fit for Nixpkgs? This is the sort of thing that is usually only consumed by very few people, and for those situations, these users can quickly build their own derivations in their `shell.nix` files or NixOS configurations.
