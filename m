From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2025.1.1 -> 2025.2.0
Date: Wed, 12 Feb 2025 19:01:09 +0000
Message-ID: <381008.c2654596807@nixpkgs.nixlore.dev>
In-Reply-To: <381008@nixpkgs.nixlore.dev>
References: <381008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381008#issuecomment-2654596807
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm still hoping this can be resolved in a nicer way, but I haven't figured this out yet.
> 
> Not nicer, but easier: [#376765 (files)](https://github.com/NixOS/nixpkgs/pull/376765/files#diff-cea960104b987ac2db5ca35c8d5b44c48c9dbe142f77b8b3526d01c64b1f896dR56)

Oo, good suggestion. I like this better than the double-versioned esbuild. Replaced it with the easier solution.
