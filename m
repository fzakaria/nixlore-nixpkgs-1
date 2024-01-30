From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packagekit: 1.2.5.1pre -> 1.2.8
Date: Tue, 30 Jan 2024 22:35:22 +0000
Message-ID: <279253.r1852517555@nixpkgs.nixlore.dev>
In-Reply-To: <279253@nixpkgs.nixlore.dev>
References: <279253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279253#pullrequestreview-1852517555
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given the state of the package the upgrade looks fine. It needs some upstream work to be fully usable again but it is not something that is introduced by this PR.

OfBorg builds on Darwin will not succeed because one of the dependency, `polkit`, is Linux only since 56aaee0ad9767359689a1c25950fc62c7751a81e.

I'm going to merge this, it's open for 3 weeks with no other feedback.

Result of `nixpkgs-review pr 279253` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  9 packages built:

- gnome.gnome-packagekit
- gnome.gnome-software
- simple-scan (gnome.simple-scan)
- libsForQt5.packagekit-qt (plasma5Packages.packagekit-qt)
- packagekit
- packagekit.dev
- packagekit.devdoc
- qt6Packages.packagekit-qt (yuzuPackages.packagekit-qt)
- system-config-printer

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
