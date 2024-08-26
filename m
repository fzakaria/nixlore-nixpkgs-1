From: "pka" <pka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbox-services: init at 0.6.0
Date: Mon, 26 Aug 2024 11:50:29 +0000
Message-ID: <335821.c2310017703@nixpkgs.nixlore.dev>
In-Reply-To: <335821@nixpkgs.nixlore.dev>
References: <335821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335821#issuecomment-2310017703
X-GitHub-Login: pka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the source directory [/build/bbox-services-0.6.1-vendor.tar.gz/mbtiles/.sqlx/](https://github.com/maplibre/martin/tree/main/mbtiles/.sqlx) is missing. Does the nixpkg toolchain somehow remove dot-files/directories from the tar.gz?
