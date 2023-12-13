From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.5.6 -> 2.6.2
Date: Wed, 13 Dec 2023 20:56:33 +0000
Message-ID: <273948.c1854688807@nixpkgs.nixlore.dev>
In-Reply-To: <273948@nixpkgs.nixlore.dev>
References: <273948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273948#issuecomment-1854688807
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273948` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- qgis-ltr

  5 packages built:

- cloudcompare
- entwine
- grass
- pdal
- qgis

QGIS LTR error:
```
       > CMake Error at cmake/FindPDAL.cmake:76 (MESSAGE):
       >   Could not find PDAL
       > Call Stack (most recent call first):
       >   CMakeLists.txt:437 (find_package)
```
