From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendDerivation': init to fix overriding issues caused by lib.extendDerivation
Date: Thu, 15 Aug 2024 14:38:00 +0000
Message-ID: <269785.c2291411255@nixpkgs.nixlore.dev>
In-Reply-To: <269785@nixpkgs.nixlore.dev>
References: <269785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269785#issuecomment-2291411255
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `extendDerivation'` implementation is indeed too complex.

Instead of adding another version of the low-level `extendDerivation` that plays well with high-level overriding, we could encourage developers to use existing functionality such as the `passthru` attribute and the `meta.broken` attribute.
