From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] opera: drop
Date: Sun, 01 Jun 2025 17:35:55 +0000
Message-ID: <411473.c2927594089@nixpkgs.nixlore.dev>
In-Reply-To: <411473@nixpkgs.nixlore.dev>
References: <411473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411473#issuecomment-2927594089
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a leaf package and a security critical component with no active maintainer. Dropping it altogether it probably the right call here. People wanting to use an old version can still use an old nixpkgs pins or vendor the `package.nix` into their config (it is a binary package, the changes in the rest of nixpkgs ecosystem will have a limited impact on it).
