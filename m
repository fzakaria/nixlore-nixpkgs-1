From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] release-lib: build packages without `meta.platforms` on all platforms
Date: Mon, 28 Oct 2024 16:11:45 +0000
Message-ID: <351919.c2442023279@nixpkgs.nixlore.dev>
In-Reply-To: <351919@nixpkgs.nixlore.dev>
References: <351919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351919#issuecomment-2442023279
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(For posterity: I talked myself into the more radical version of this after seeing that the `[ "x86-64-linux" ]` default was not, as I had assumed, “we’re expanding platform support but old derivations without anything set will assume they only run on the default platform” but instead “these things aren’t building on Hydra at *all* and we should fix that”.)
