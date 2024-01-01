From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell package compact is not broken.
Date: Mon, 01 Jan 2024 14:14:31 +0000
Message-ID: <273212.c1873345135@nixpkgs.nixlore.dev>
In-Reply-To: <273212@nixpkgs.nixlore.dev>
References: <273212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273212#issuecomment-1873345135
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx. To save us roundtrips I just fixed this on haskell-updates.

For future reference:
* Please choose a commit message adhering to our contributor guidelines.
* Your transitive-broken.yaml included a lot of noise which was not reflected by your hackage-packages.nix file. I opted to running regenerate-hackage-packages.nix --fast to avoid that. Another valid solution would have been to include all changes to hackage-packages.nix.
