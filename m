From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Mon, 30 Jun 2025 21:21:43 +0000
Message-ID: <315337.c3020805420@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-3020805420
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pluiedev wrote:

> ❌ Only `mkDerivation`

i see `finalAttrs` used in at least build{Rust,Npm}Package now, so it seems this limitation is no longer current as such.

on another note, once #273815 hits maybe that'd help find a preferred approach.
