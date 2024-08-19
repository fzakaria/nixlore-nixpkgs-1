From: "pka" <pka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbox-services: init at 0.6.0
Date: Mon, 19 Aug 2024 18:15:31 +0000
Message-ID: <335821.c2297157853@nixpkgs.nixlore.dev>
In-Reply-To: <335821@nixpkgs.nixlore.dev>
References: <335821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335821#issuecomment-2297157853
X-GitHub-Login: pka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why the build of the [mbtiles](https://github.com/maplibre/martin/tree/main/mbtiles) package is failing. Which build command is executed? There are mutliple binaries in the bbox package. If you build in the `bbox-server` subdirectory, all standard services are included.
