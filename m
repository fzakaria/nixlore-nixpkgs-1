From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Wed, 11 Jun 2025 02:44:07 +0000
Message-ID: <415566.c2961068924@nixpkgs.nixlore.dev>
In-Reply-To: <415566@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#issuecomment-2961068924
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may want to be more explicit: x86_64-darwin support will be removed once it is no longer possible to target it using Rosetta 2 on the latest OS release (because that’s what the builders will be running).

> Updated to 26.11–27.11 based on discussion with Randy on Matrix.

If the limited Rosetta 2 works with nixpkgs, we might be able to continue support until 29.11. It depends on what exactly Apple means by that, which we (unfortunately) won’t know until the first beta with of macOS 28 is released.
