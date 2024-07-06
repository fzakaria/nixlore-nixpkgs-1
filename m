From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlock: 0.3.0-unstable-2024-04-24 -> 0.4.0
Date: Sat, 06 Jul 2024 02:51:53 +0000
Message-ID: <324937.c2211601878@nixpkgs.nixlore.dev>
In-Reply-To: <324937@nixpkgs.nixlore.dev>
References: <324937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324937#issuecomment-2211601878
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be rebased on the current `master` first, then set the `passthru.updateScript` to use `nix-update-script`.
