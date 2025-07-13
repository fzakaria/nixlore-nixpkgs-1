From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: Fall back to fullName for the license name
Date: Sun, 13 Jul 2025 12:43:13 +0000
Message-ID: <424808.c3067026607@nixpkgs.nixlore.dev>
In-Reply-To: <424808@nixpkgs.nixlore.dev>
References: <424808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424808#issuecomment-3067026607
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I would consider it a problem outright to have no shortName defined. In fact, for some of the licenses listed in `licenses.nix` I would even consider it beneficial if they had no shortName set.

One of the examples where I would argue that the purpose of the short name is somewhat lost is `bsdAxisNoDisclaimerUnmodified`, where it is probably more digestible for error message and search purposes to just fall back to the full name of "BSD-Axis without Warranty Disclaimer with Unmodified requirement".
