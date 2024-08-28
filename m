From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnupatch: 2.7.6 -> 2.7.6-unstable-2024-08-25
Date: Wed, 28 Aug 2024 20:15:48 +0000
Message-ID: <337961.c2316173410@nixpkgs.nixlore.dev>
In-Reply-To: <337961@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961#issuecomment-2316173410
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I don’t feel entirely confident to review this gnarly stdenv bootstrap stuff but I’ll try to take a closer look soon.

Could we avoid some of the bootstrapping issues by just using `fetchurl`? I don’t know if we need `fetchzip` specifically for this.
