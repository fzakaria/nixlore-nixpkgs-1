From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grass: use default python version
Date: Mon, 09 Dec 2024 08:16:33 +0000
Message-ID: <359762.c2527229274@nixpkgs.nixlore.dev>
In-Reply-To: <359762@nixpkgs.nixlore.dev>
References: <359762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359762#issuecomment-2527229274
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Grass is not pinned to 3.11 on master. Not sure what you are doing, but since there's no change, there's no conflict

@Aleksanaa ,  in master, GRASS is [pinned to use Python 3.11 here](https://github.com/NixOS/nixpkgs/blob/45364c3d8a6d2f37d66154ddd291c183116938bf/pkgs/applications/gis/grass/default.nix#L32) . We did the change [here](https://github.com/NixOS/nixpkgs/commit/1e0e33c132dbc1ddb852a3bcb6a6429087060321) .
