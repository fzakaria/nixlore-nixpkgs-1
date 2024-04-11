From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc (cross-compiled from Darwin)
Date: Thu, 11 Apr 2024 19:45:22 +0000
Message-ID: <303193.c2050403486@nixpkgs.nixlore.dev>
In-Reply-To: <303193@nixpkgs.nixlore.dev>
References: <303193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303193#issuecomment-2050403486
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * APFS can do case-sensitive volumes, so I'll probably file a bug for the two relevant Nix installers to consider doing that (credits to @lheckemann for bringing this up)
> * we'll probably don't need the `ADVISORIES` file anyways, so we can probably mess around with some fetchpatch-like construct. Will try to do so soonish.

https://github.com/NixOS/nix/issues/2415 claims that a case-sensitive filesystem will still not allow two files that differ only by case. I haven't tested it myself. (Regardless, AFAIK it's not possible to switch without erasing the volume, so this could only potentially help new installs.)
