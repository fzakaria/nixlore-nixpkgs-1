From: "spitulax" <spitulax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapper: 4.4.4 -> 4.4.5
Date: Mon, 22 Jul 2024 11:11:05 +0000
Message-ID: <328441.c2242700272@nixpkgs.nixlore.dev>
In-Reply-To: <328441@nixpkgs.nixlore.dev>
References: <328441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328441#issuecomment-2242700272
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the hash by prefetching but accidentally picked the latest commit. Nix successfully built this derivation in my case because it used the prefetched source even though the revision specified was `4.4.5`. Nix fetched the correct commit after I changed the hash. I don't know what has really happened so I would like to be enlightened about this.
