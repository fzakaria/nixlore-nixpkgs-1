From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hopengpg-tools: Unmark broken
Date: Tue, 19 Dec 2023 14:33:58 +0000
Message-ID: <275414.c1862871496@nixpkgs.nixlore.dev>
In-Reply-To: <275414@nixpkgs.nixlore.dev>
References: <275414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275414#issuecomment-1862871496
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry. I just noticed you are manually editing hackage-packages.nix. That won’t work because that file gets frequently auto-regenerated.

The correct solution is to override this in configuration-common.nix. You can have a look at that file it has plenty of examples and your case is a very usual one.
