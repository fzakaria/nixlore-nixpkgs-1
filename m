From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phraze: init at 0.3.11
Date: Wed, 03 Jul 2024 17:00:00 +0000
Message-ID: <323762.c2206801362@nixpkgs.nixlore.dev>
In-Reply-To: <323762@nixpkgs.nixlore.dev>
References: <323762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323762#issuecomment-2206801362
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sts10 I don't think you need to worry too much about release speed. We're sitting on entire ecosystems worth of packages, many of which takes a lot more effort to update due to complicated build instructions and a ton of dependencies. I'd say feel free to go at your own pace without worrying about nixpkgs, but I guess it would affect x123 more as the package maintainer and the users waiting for updates more than it affects me, so prefer their opinion over mine.

The installation instructions are a bit complicated. In contrast to lots of other package managers, nix doesn't really promote installing stuff in the global environment (with the command `nix-env -iA <package-name>`). It's usually recommended to use the packages through either a nixos/darwin/home-manager configuration, or through a nix-shell (or similar nix-based development environments). However, most nix users are already aware of this, so they will probably install it as they see fit and ignore the command. Maybe it would be best to link to the package through a repology badge or something similar?
