From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libsForQt5.qtwebengine.out
Date: Fri, 18 Apr 2025 12:37:50 +0000
Message-ID: <393832.c2815371688@nixpkgs.nixlore.dev>
In-Reply-To: <393832@nixpkgs.nixlore.dev>
References: <393832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393832#issuecomment-2815371688
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it would still be _good_ to update calamares to qt6, but it won't help much with reproduciblity (except not having to rebuild 2 versions of this beast of a library ;) )
> 
> Yeah! I had a quick look at the project to see the possibility of migrating but from what I see, it looks like is still pretty tightly coupled to Qt 5. Migrating to Qt 6 might not be straightforward — though it could be a fun challenge to experiment with at some point 😄

https://github.com/calamares/calamares/tree/calamares/src/qml does show some qt6 support, and https://github.com/NixOS/nixpkgs/pull/399668 does build, but I haven't tested it.
