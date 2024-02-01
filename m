From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Wrap executables in environment containing numpy
Date: Thu, 01 Feb 2024 06:59:41 +0000
Message-ID: <285391.c1920633476@nixpkgs.nixlore.dev>
In-Reply-To: <285391@nixpkgs.nixlore.dev>
References: <285391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285391#issuecomment-1920633476
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wondering how [gdal2tiles tests](https://github.com/OSGeo/gdal/blob/master/autotest/pyscripts/test_gdal2tiles.py) are passing if we are missing some dependency.
