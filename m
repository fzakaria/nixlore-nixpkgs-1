From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] teleport_12: 12.4.20 -> 12.4.23
Date: Mon, 20 Nov 2023 18:54:34 +0000
Message-ID: <267271.c1819628388@nixpkgs.nixlore.dev>
In-Reply-To: <267271@nixpkgs.nixlore.dev>
References: <267271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267271#issuecomment-1819628388
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess these are all dependency-vulnerabilities and they haven't done an equivalent bump-release for 11?

It looks like the 12.4.22 contains a fix for Teleport itself (marked as critical): https://github.com/gravitational/teleport/releases/tag/v12.4.22

12.4.23 appears to only contains fixes for the deps: https://github.com/gravitational/teleport/releases/tag/v12.4.23

I do not think 11.x will receive a backport as it is EOL since ~ the release of the 14.0.
