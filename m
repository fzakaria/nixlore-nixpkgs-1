From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.7.3 -> 3.8.0
Date: Mon, 20 Nov 2023 20:33:11 +0000
Message-ID: <267990.c1819763036@nixpkgs.nixlore.dev>
In-Reply-To: <267990@nixpkgs.nixlore.dev>
References: <267990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267990#issuecomment-1819763036
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TileDB is not updated most probably because the newer versions are depending on cloning of external projects during configuration.

This approach can be handy workaround for packaging TileDB - https://github.com/mujx/nheko/issues/271#issuecomment-376198319
