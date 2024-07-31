From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 31 Jul 2024 01:24:44 +0000
Message-ID: <287852.r2208970569@nixpkgs.nixlore.dev>
In-Reply-To: <287852@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#pullrequestreview-2208970569
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most build helpers would respect user-specified phases. For example, this is how `buildGoModule` provides its `buildPhase`:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L202

Are there solid reasons to prohibit users from specifying the `buildPhase` and the `installPhase`?
