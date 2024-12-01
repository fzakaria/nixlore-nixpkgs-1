From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv.mkDerivation: support output checks with and without structuredAttrs
Date: Sun, 01 Dec 2024 09:23:51 +0000
Message-ID: <357054.c2509652750@nixpkgs.nixlore.dev>
In-Reply-To: <357054@nixpkgs.nixlore.dev>
References: <357054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357054#issuecomment-2509652750
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not great performance-wise

How can I run those performance tests myself?

> (ignore cpuTime)

What else should I be looking at, then?

In general: Is there some documentation somewhere on writing performant nix code for such heavily used code paths as `mkDerivation`?
