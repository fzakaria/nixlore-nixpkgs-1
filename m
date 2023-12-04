From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-autoupdate: init at 1.2.30
Date: Mon, 04 Dec 2023 09:44:17 +0000
Message-ID: <271752.c1838177743@nixpkgs.nixlore.dev>
In-Reply-To: <271752@nixpkgs.nixlore.dev>
References: <271752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271752#issuecomment-1838177743
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if `https://launchermeta.mojang.com/v1` or `https://redstone-launcher.mojang.com/release/v2/` is a more correct source.

We use `piston-data.mojang.com` at Prism Launcher. The other two endpoints mirror the same data afaik. No matter which endpoint you use, most manifests reference piston-data, so it seems like that's the definitive source.
