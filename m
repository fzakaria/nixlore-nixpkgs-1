From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Mon, 04 Mar 2024 10:51:55 +0000
Message-ID: <292494.c1976303433@nixpkgs.nixlore.dev>
In-Reply-To: <292494@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#issuecomment-1976303433
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cha` seems fine for regular web browsing. But I tested out `mancha`:
```
$ result/bin/mancha nix
cha: Can't load man:nix (no manual entry for nix)
```
(and yes, `/run/current-system/sw/share/man/man1/nix.1.gz` exists)
