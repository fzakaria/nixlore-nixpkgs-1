From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Sat, 23 Aug 2025 23:39:08 +0000
Message-ID: <387337.c3217479586@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-3217479586
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a change factoring out some stuff to slightly de-clutter the `create_vendor` function and hopefully made some of the logic more readable.
[Diff](https://github.com/NixOS/nixpkgs/compare/7c0a41269d9d891ffb1a9dae5d004576f350b791..e4d6c1606565171ca510d0c1cbd553ae59902232)
