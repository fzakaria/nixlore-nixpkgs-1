From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Stopped working with inv-sig-helper?
Date: Thu, 19 Feb 2026 16:38:26 +0000
Message-ID: <415116.c3928420708@nixpkgs.nixlore.dev>
In-Reply-To: <415116@nixpkgs.nixlore.dev>
References: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-3928420708
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like I mentioned above, you can’t currently package deno packages in nixpkgs. Current PR along those lines is https://github.com/NixOS/nixpkgs/pull/453904.

I made a separate repo for the `buildDenoPackage` now, since I don't expect this to ever get merged into nixpkgs due to nobody reviewing my code.

https://github.com/aMOPel/deno2nix
