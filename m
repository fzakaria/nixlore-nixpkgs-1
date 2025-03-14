From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use hash instead of sha256 attribute for fetchHex and buildHex
Date: Fri, 14 Mar 2025 23:51:00 +0000
Message-ID: <389523.c2726023148@nixpkgs.nixlore.dev>
In-Reply-To: <389523@nixpkgs.nixlore.dev>
References: <389523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389523#issuecomment-2726023148
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up @adamcstephens, can you point me to at least one 2nix generator that is using `buildMix`, please?

I think I can rework this PR to be backwards compatible and issue a deprecation warning.
