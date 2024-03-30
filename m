From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 02:33:17 +0000
Message-ID: <300028.c2027885022@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027885022
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I understand (and feel the same) that there should be mechanisms in place for when a critical issue arrises that **does** affect NixOS. Perhaps it is an option to update nixpkgs even though binaries aren't available yet? That way, users would get the update ASAP, even if this means local rebuilds for the time being.

+1 on this. If I understand this correctly, the binary cache was always meant to be a convenience feature to save a bunch of time rebuilding on an otherwise source-based system, rather than an integral part of the functioning of Nix. From that perspective, I think one could argue that the additional time spent on a rebuild is very much worth avoiding a security vulnerability for anyone who pulls in the affected package. On a related note, is anyone aware of the existence of any centralised location to check if any given Nixpkgs commit contains vulnerabilities that were fixed in a later version (for those who do not regularly keep track of Github Issues)?
