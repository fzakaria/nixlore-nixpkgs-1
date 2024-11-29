From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.discover
Date: Fri, 29 Nov 2024 11:37:47 +0000
Message-ID: <359592.c2507638066@nixpkgs.nixlore.dev>
In-Reply-To: <359592@nixpkgs.nixlore.dev>
References: <359592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359592#issuecomment-2507638066
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to explicitly say `kdePackages.discover` to get the Qt6 discover. Just referring to the package `discover` will default to the qt5 version. No matter what DE you are on.

This is, in fact, how i came across this issue: Friend of mine wasn't careful and just referred to `discover` expecting it to magically work. And, for the longest time, it did work. Until this exploded.
