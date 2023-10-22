From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tau-hydrogen: 1.0.11 -> 1.0.13
Date: Sun, 22 Oct 2023 19:52:30 +0000
Message-ID: <262559.c1774183782@nixpkgs.nixlore.dev>
In-Reply-To: <262559@nixpkgs.nixlore.dev>
References: <262559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262559#issuecomment-1774183782
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm apologies for the delay in communication. This package does not have any binaries, and only has images and theme data. This package is however needed by libhelium alongside tau-helium, which has still not been approved, and libbismuth, which I've not pushed yet. libhelium is the dependency for skiff-desktop.

I think we should go forward with the new version. I've tested the build on my device, and there's a few new SVG icons.
