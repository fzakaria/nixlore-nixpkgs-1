From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.7.2 -> 2.8.0
Date: Fri, 06 Sep 2024 17:55:59 +0000
Message-ID: <340015.c2334558894@nixpkgs.nixlore.dev>
In-Reply-To: <340015@nixpkgs.nixlore.dev>
References: <340015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340015#issuecomment-2334558894
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr -P qgis -P qgis-ltr 340015` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- grass

  1 package built:

- pdal

grass is broken on darwin on master:
```sh
grass> patching file db/drivers/mysql/db.c
grass> Hunk #1 FAILED at 52.
grass> 1 out of 1 hunk FAILED -- saving rejects to file db/drivers/mysql/db.c.rej
```
