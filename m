From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots_0_18: init at 0.18.0
Date: Mon, 29 Jul 2024 07:39:10 +0000
Message-ID: <330630.c2255216061@nixpkgs.nixlore.dev>
In-Reply-To: <330630@nixpkgs.nixlore.dev>
References: <330630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330630#issuecomment-2255216061
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we need to fix wlroots version from swayfx & scenefx

It seems that [move wlroots to aliases.nix](https://github.com/NixOS/nixpkgs/pull/252816) is still usefull, to avoid other packages use `wlroots` which is unstable
