From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.3.0 -> 9.3.1
Date: Tue, 05 Dec 2023 09:08:59 +0000
Message-ID: <271993.c1840319544@nixpkgs.nixlore.dev>
In-Reply-To: <271993@nixpkgs.nixlore.dev>
References: <271993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271993#issuecomment-1840319544
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GDAL's `test_osr_esri_28` test is failing with PROJ 9.3.1.

For now, this test is disabled and it will be [fixed](https://github.com/OSGeo/gdal/commit/3466b183823f065b7325ec5bb73b1807107e8d36) in next GDAL release.
