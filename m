From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Sun, 11 Aug 2024 10:22:54 +0000
Message-ID: <333660.c2282708757@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2282708757
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed there is an override for turbogit in top-level. Not a problem but it seems relevant so just for the future reference:

https://github.com/NixOS/nixpkgs/blob/3bd94b7cc38f180e807b11b5c331c0c2874666fb/pkgs/top-level/all-packages.nix#L19210-L19227
