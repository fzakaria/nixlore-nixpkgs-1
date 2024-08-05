From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org gets stuck in certain Docker environments
Date: Mon, 05 Aug 2024 17:52:54 +0000
Message-ID: <332521.c2269600360@nixpkgs.nixlore.dev>
In-Reply-To: <332521@nixpkgs.nixlore.dev>
References: <332521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332521#issuecomment-2269600360
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The nix repo is in github.com/nixos/nix (this repo is for nixpkgs) and
2. `nix-env` is atrociously slow and generally discouraged, you might consider using the alternatives mentioned at https://stop-using-nix-env.privatevoid.net/
