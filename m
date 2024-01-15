From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add server support
Date: Mon, 15 Jan 2024 09:12:06 +0000
Message-ID: <267301.c1891636951@nixpkgs.nixlore.dev>
In-Reply-To: <267301@nixpkgs.nixlore.dev>
References: <267301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267301#issuecomment-1891636951
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nialov , thank you very much for reviewing

> Getting a build error for `PDAL` which is a bit unexpected I guess?

I think, the reason why `pdal` build was failing at the moment of your review was because of latest `staging-next` containing some breaking `libxml` change which [broke PDAL](https://github.com/NixOS/nixpkgs/pull/275620#issuecomment-1880064723) . 

`staging-next` branch was merged 3 days ago and our [PDAL fix](https://github.com/NixOS/nixpkgs/pull/273948) was merged yesterday.
