From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] python312Packages.netbox-interface-synchronization: init at 4.1.4
Date: Sun, 19 Jan 2025 17:56:23 +0000
Message-ID: <374621.c2600961000@nixpkgs.nixlore.dev>
In-Reply-To: <374621@nixpkgs.nixlore.dev>
References: <374621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374621#issuecomment-2600961000
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine for python 3.11 on master. But since this is a new package, a build failure here is not a regression either.

It complains about a missing `attrs`, which is interesting in light of https://github.com/NixOS/nixpkgs/pull/374138#issuecomment-2596320874 @felbinger.
