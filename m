From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: handle *Phases variables __structuredAttrs-agnostically (round 2)
Date: Mon, 16 Dec 2024 21:36:10 +0000
Message-ID: <352709.c2546855502@nixpkgs.nixlore.dev>
In-Reply-To: <352709@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709#issuecomment-2546855502
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build logs don't show why OfBorg failed to build the package tests, and I cannot reproduce such failures on my laptop (all built successfully).

I looked through the failures / logs. Some seem to be timeouts, some failing dependencies, e.g. diffoscope (for which I had observed build failures on staging lately, too).

None of that seems related to the changes here.
