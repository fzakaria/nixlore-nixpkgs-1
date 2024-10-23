From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x509-limbo: remove
Date: Wed, 23 Oct 2024 04:10:14 +0000
Message-ID: <344812.r2387021285@nixpkgs.nixlore.dev>
In-Reply-To: <344812@nixpkgs.nixlore.dev>
References: <344812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344812#pullrequestreview-2387021285
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You just drop youself from maintainer list.

Also if you don't think others will use it, don't add it in the first place. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package

Also if you drop a package, you have to add an deprecation alias in `pkgs/top-level/aliases.nix`.
