From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Sun, 15 Dec 2024 23:09:31 +0000
Message-ID: <359366.c2544158101@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-2544158101
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for solutions, I think one option we should explore is P2P hosting. This usually doesn't work well for most other things but I think it could work well here for multiple reasons:

- We wouldn't be hosting the content in any official capacity; the broader project isn't on the hook for anything
- It's trivial for community members to set up mirrors
- Those who already have a sufficiently pseudonymous seedbox or similar don't really assume much risk; if there even is any in practice
- This is only used for a small subset of packages that we cannot trivially host otherwise
- If things do get "lost", it's trivial to re-populate the distributed storage because it's extremely likely that some user still has the original binary in their Nix store.

If we used i.e. IPFS, we could even make content accessible via HTTPS via a public gateway.

We'd need some sort of index for seeders to follow and it'd be best if this could be declared in Nixpkgs itself.

I'm not too deep into distributed hosting and have no idea how feasible any of this actually is or how you'd implement it, I just wanted to get the idea out there.
