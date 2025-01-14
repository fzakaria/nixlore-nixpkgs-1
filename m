From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {buildRustCrate, defaultCrateOverrides}: remove
Date: Tue, 14 Jan 2025 15:20:47 +0000
Message-ID: <373744.c2590224298@nixpkgs.nixlore.dev>
In-Reply-To: <373744@nixpkgs.nixlore.dev>
References: <373744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373744#issuecomment-2590224298
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have other language‐specific packaging utilities in Nixpkgs that can’t be used in Nixpkgs (e.g., various modes that let you IFD a lock file). I’m not sure why this one specifically needs to be removed? But I don’t object to moving it to `crate2nix`, if nothing else is using it at this point.

At yesterday's Nix Darmstadt meetup, I raised the question of what the usual procedure for build helpers not anymore required by other packages in nixpkgs is, and was encouraged to open a PR for proposing the removal, one of the reasons being to reduce bloat of the nixpkgs repository.
If the final outcome is a rejection of this PR combined with renewed interest in maintaining both `buildRustCrate` and `defaultCrateOverrides` in-tree, I am perfectly happy with that as well.
