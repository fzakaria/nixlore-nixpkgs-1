From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Tue, 18 Feb 2025 19:23:29 +0000
Message-ID: <383163.c2666733442@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2666733442
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug reports I've already opened for this:

* [Fix Pothos build with poco 1.14.1](https://github.com/pothosware/PothosBlocks/issues/80)
* [Fix poco when building with `pkgsStatic.poco`](https://github.com/pocoproject/poco/issues/4871)
* [Fix  craftos-pc to build with poco 1.14.1](https://github.com/MCJack123/craftos2/issues/391)
* [Fix collabora-online build with poco 1.14.1](https://github.com/CollaboraOnline/online/issues/11175) -> [Pull Request](https://github.com/CollaboraOnline/online/pull/11196)
