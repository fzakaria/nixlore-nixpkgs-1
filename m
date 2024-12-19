From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifine: 1.21.1_HD_U_J1 -> 1.21.3_HD_U_J2
Date: Thu, 19 Dec 2024 12:35:59 +0000
Message-ID: <363862.c2553720009@nixpkgs.nixlore.dev>
In-Reply-To: <363862@nixpkgs.nixlore.dev>
References: <363862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363862#issuecomment-2553720009
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike `modrinth`, there are not one, but [39 versions](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=optifine) of optifine coexisting under the `optifinePackages` unbrella. I don't think it's a wise choice, although it's certainly doable, to put 39 files in `pkgs/by-name/op` instead of the current `versions.json`.
