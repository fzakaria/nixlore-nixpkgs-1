From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankama-launcher: 3.12.26 -> 3.12.27
Date: Wed, 11 Dec 2024 14:00:25 +0000
Message-ID: <363713.c2536068207@nixpkgs.nixlore.dev>
In-Reply-To: <363713@nixpkgs.nixlore.dev>
References: <363713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363713#issuecomment-2536068207
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, I've ran into an issue with your package (I actually ran in the same issue myself trying to package it.). It seems that whenever the launcher self updates, it completely stops working, making the launcher unusable despite having deleted `$XDG_CONFIG_HOME/zaap`. These are the logs I get:

I tried the latest version from the nixpkgs `master` branch and it seems to work fine.
Though, [it has not yet landed in `nixos-unstable`](https://nixpkgs-tracker.ocfox.me/?pr=363713).
Maybe, try again with the new version when available.
