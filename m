From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python313Packages.netapp-ontap: fix build, python313Packages.marshmallow: 3.21.1 -> 3.26.1
Date: Mon, 10 Feb 2025 17:48:52 +0000
Message-ID: <380908.c2648801247@nixpkgs.nixlore.dev>
In-Reply-To: <380908@nixpkgs.nixlore.dev>
References: <380908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380908#issuecomment-2648801247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ansible-doctor

fixed in the latest commit

> dbx

unfree

> localstack 

fails because of missing plux dep, unrelated

> private-gpt

~~fails because of missing cryptography and watchdog version constraint, unrelated~~ fixed

> tribler

~~fails because of webtest-aiohttp and libtorrent-rasterbar~~ fixed

> wapiti

fails with many type errors in the tests

> python312Packages.aiohttp-apispec

~~fails because of missing fixtures~~ fixed

> python312Packages.pyipv8

~~also fails on webtest-aiohttp~~ fixed

> python312Packages.great-expectations

missing dependencies, pydantic errors

> python312Packages.webargs

~~fails because of webset-aiohttp~~ fixed

> python312Packages.webtest-aiohttp

~~fails because of missing fixtures~~ fixed
