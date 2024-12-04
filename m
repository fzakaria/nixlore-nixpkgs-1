From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{gnome,pantheon,cinnamon,budgie}: Standardize notExcluded
Date: Wed, 04 Dec 2024 01:13:07 +0000
Message-ID: <360817.c2515924620@nixpkgs.nixlore.dev>
In-Reply-To: <360817@nixpkgs.nixlore.dev>
References: <360817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360817#issuecomment-2515924620
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the negation and renamed the function to `disablePackageByName`.

Now `nix-build -A nixosTests.gnome -A nixosTests.cinnamon -A nixosTests.pantheon -A nixosTests.budgie` pass successfully.
