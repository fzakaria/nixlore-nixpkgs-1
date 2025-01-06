From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkKdeDerivation: do not use stdenv from `qt6Packages`
Date: Mon, 06 Jan 2025 15:29:31 +0000
Message-ID: <371466.c2573348747@nixpkgs.nixlore.dev>
In-Reply-To: <371466@nixpkgs.nixlore.dev>
References: <371466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371466#issuecomment-2573348747
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `lib.dontRecurseIntoAttrs` work for individual packages?

Anyway this should probably just be deprecated in the same way that `qt6Packages.stdenv` is.

Edit: Oh, it wasn’t even present before. Please just remove `lib.removeAttrs [ "stdenv" ] qt6Packages` instead.
