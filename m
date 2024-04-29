From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `wineWowPackages`: No printers found
Date: Mon, 29 Apr 2024 15:28:35 +0000
Message-ID: <307042.c2083041021@nixpkgs.nixlore.dev>
In-Reply-To: <307042@nixpkgs.nixlore.dev>
References: <307042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307042#issuecomment-2083041021
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to try whether adding `cups` to `pkgconfig64remove` fixes it, I made a branch [here](https://github.com/SuperSamus/nixpkgs/tree/wine-wow-cups).

You can test it with:
```
nix shell github:SuperSamus/nixpkgs/wine-wow-cups#wineWowPackages.unstableFull
```
(I didn't test anything)
