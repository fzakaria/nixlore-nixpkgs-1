From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Thu, 20 Mar 2025 12:46:47 +0000
Message-ID: <334195.c2740343828@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-2740343828
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I remember propagating the additional dependencies seeming like it would be viable and not *too* much of a headache, just not as clean as absolute path references if we could achieve them. But yes, the patch we have changes semantics in ways that break the expectations of `.pc` authors and have led to actual confusion/breakage in Nixpkgs, so it’s not a good thing, even if the upstream semantics are bad.
