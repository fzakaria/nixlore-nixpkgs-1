From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add server support
Date: Wed, 18 Sep 2024 10:20:19 +0000
Message-ID: <267301.c2358085957@nixpkgs.nixlore.dev>
In-Reply-To: <267301@nixpkgs.nixlore.dev>
References: <267301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267301#issuecomment-2358085957
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: I've tested on the rebased version, build is passing and the executable is working fine (I tested only simple stuff: GetCapabilities and GetMap on a basic project).

Great thanks for reviewing this PR. I rebased it on current master.

The only remaining todo is to disable server by default and add some user friendly way to override it with `withServer = true `. Currently, it is quite hard to do, because [qgis-unwrapped being called in let binding](https://github.com/NixOS/nixpkgs/blob/54a3f8fe8a5124b3f4cf43a77618bb91186f4d97/pkgs/applications/gis/qgis/default.nix#L10) . Any suggestion ?
