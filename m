From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove useFetchCargoVendor usages
Date: Sat, 26 Jul 2025 10:27:27 +0000
Message-ID: <421558.c3121597471@nixpkgs.nixlore.dev>
In-Reply-To: <421558@nixpkgs.nixlore.dev>
References: <421558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421558#issuecomment-3121597471
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To document the discussion from the Nix Rust matrix room: There were concerns with merging this before the current 25.05 staging cycle finishes, which would allow applying the same treewide there to avoid backport conflicts. However, staging-next-25.05 is landing in a week so we've decided to go ahead with this now and apply a similar treewide on 25.05 once it's possible. Also to avoid any new uses being introduced, a warning will be added by #428565.
