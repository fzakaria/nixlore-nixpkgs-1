From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Wed, 15 Nov 2023 14:15:33 +0000
Message-ID: <266270.c1812612264@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1812612264
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * _onlyoffice_: @nh2 @GTrunSec

If I understand correctly, it only affects `onlyoffice-documentserver` (https://github.com/NixOS/nixpkgs/blob/ae51425e85fe38d5cc812f5d9681b8a9b534688b/nixos/modules/services/web-apps/onlyoffice.nix), for which I think @SuperSandro2000 is the maintainer (@GTrunSec and @nh2 are only for the desktop version which doesn't use postgres).
