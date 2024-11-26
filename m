From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.meta.platformMatch: expand to partial systems without parsed & change some packages to using meta.badPlatforms
Date: Tue, 26 Nov 2024 22:40:13 +0000
Message-ID: <348192.rc1859318146@nixpkgs.nixlore.dev>
In-Reply-To: <348192.rc1858923693@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev> <348192.rc1858923693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192#discussion_r1859318146
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix

> How does this PR relate to the "warning system" effort?

This PR mainly just makes the `badPlatform` meta attribute less strict. This allows us to have more flexibility and doesn't require the hack of adding a parsed empty attribute set and doesn't require using the predicates in `lib.system`.

My goal is this PR serves as a starting point to transition over a lot of the broken uses to bad platforms.
