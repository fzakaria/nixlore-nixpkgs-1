From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.migen: unstable-2024-07-21 -> 0.9.2-unstable-2024-12-25
Date: Sat, 28 Dec 2024 22:08:24 +0000
Message-ID: <368875.c2564494781@nixpkgs.nixlore.dev>
In-Reply-To: <368875@nixpkgs.nixlore.dev>
References: <368875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368875#issuecomment-2564494781
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the issue of using a specific release instead of a commit in between?

Migen hasn't tagged a release in 5 years, so using the last release would leave us with a very outdated version.

The `0.9.2-` at the start is the last released version prior to the commit we're using; nothing's actually changed there, I've just changed the package to follow [the rules for unstable version numbers](https://github.com/NixOS/nixpkgs/blob/8fb763e05c822cb5b180cbe072ff7971da8097e7/pkgs/README.md?plain=1#L389).
