From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libxml2 overrides can result in multiple versions being in the closure leading to runtime errors
Date: Thu, 10 Oct 2024 20:14:18 +0000
Message-ID: <347085.c2405959848@nixpkgs.nixlore.dev>
In-Reply-To: <347085@nixpkgs.nixlore.dev>
References: <347085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347085#issuecomment-2405959848
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A list of packages with an override to address:

- [x] libspatialite: https://github.com/NixOS/nixpkgs/pull/347724
- [ ] postgresql
- [ ] grass
- [ ] gdal
- [ ] mapnik
- [ ] pdal
- [ ] librasterlite2
- [ ] mysql-workbench
- [ ] armagetronad
- [ ] mapserver
