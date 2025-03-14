From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use hash instead of sha256 attribute for fetchHex and buildHex
Date: Fri, 14 Mar 2025 11:41:01 +0000
Message-ID: <389523.c2724425614@nixpkgs.nixlore.dev>
In-Reply-To: <389523@nixpkgs.nixlore.dev>
References: <389523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389523#issuecomment-2724425614
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a breaking change for any out of tree uses. There are multiple 2nix generators that used buildMix. Perhaps we should have a deprecation or warning period.
