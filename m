From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: add setup hook script to unpack DMG files
Date: Thu, 22 Feb 2024 20:30:10 +0000
Message-ID: <289900.c1960263282@nixpkgs.nixlore.dev>
In-Reply-To: <289900@nixpkgs.nixlore.dev>
References: <289900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289900#issuecomment-1960263282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❓ Are the changes in this PR eligible to be merged into `master` instead of `staging`?

No, its just 101 to 500 rebuilds. How did you get that idea?

> ❓ Are nixpkgs folks onboard for `_tryUnpackDmg` to use the external `/usr/bin/hdiutil` program?
> Could this be improved by creating an out-of-tree reference to `hdiutil` or somehow including/referencing it in nix by other means?

Is that a program by apple installed by default or with xcode?
I don't think we have anything other than system features to reflect this.
