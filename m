From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Wed, 23 Apr 2025 16:14:32 +0000
Message-ID: <401003.r2787864654@nixpkgs.nixlore.dev>
In-Reply-To: <401003@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#pullrequestreview-2787864654
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I left a few recommendations for changes.

You could also consider providing an [update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates). Something like `passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };` might just work, but I remember that `nix-update` had difficulties with unstable Git versions in the past.
