From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add package simplex-chat
Date: Mon, 11 Dec 2023 12:32:06 +0000
Message-ID: <273238.c1849988641@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238#issuecomment-1849988641
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is relevant: running `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 273238"` gives me error `error: cannot build '/nix/store/vkdrajkkggmc3qhji8b73p92yxrp6cd1-cabal2nix-simplex-chat.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled`
