From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use hash instead of sha256 attribute for fetchHex and buildHex
Date: Sat, 15 Mar 2025 01:37:09 +0000
Message-ID: <389523.c2726100866@nixpkgs.nixlore.dev>
In-Reply-To: <389523@nixpkgs.nixlore.dev>
References: <389523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389523#issuecomment-2726100866
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both of these generators read the hash out of mix.lock and use it for sha256 in sha256 format, not nix hash format.
