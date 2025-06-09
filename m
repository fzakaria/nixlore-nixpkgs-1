From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Mon, 09 Jun 2025 17:00:23 +0000
Message-ID: <402103.c2956370731@nixpkgs.nixlore.dev>
In-Reply-To: <402103@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#issuecomment-2956370731
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not really since I'm mostly doing this for adding the meta info which i tried to do in `overrides.nix` in #322521

now that i think about it, it would actually be an option to make the update.py generate individual packages to pkgs/by-name and splitting the `overrides.nix` into many small `override.nix`
