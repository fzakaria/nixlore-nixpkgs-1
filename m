From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man: remove BerkeleyDB dependency
Date: Mon, 14 Apr 2025 12:42:53 +0000
Message-ID: <397409.r2764213694@nixpkgs.nixlore.dev>
In-Reply-To: <397409@nixpkgs.nixlore.dev>
References: <397409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397409#pullrequestreview-2764213694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this by setting the following in NixOS:

```nix
documentation.man.man-db.package = pkgs.man-db.override { db = pkgs.gdbm; };
```
and running `man man` and `man -K StateDirectory=`.

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
