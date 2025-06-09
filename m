From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uae: unbreak
Date: Mon, 09 Jun 2025 22:20:31 +0000
Message-ID: <415052.c2957166271@nixpkgs.nixlore.dev>
In-Reply-To: <415052@nixpkgs.nixlore.dev>
References: <415052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415052#issuecomment-2957166271
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unbreak uae on GCC 14. The package is unmaintained and pulled from archive.org, but the compilation works with a few flags disabled. Ideally we should package some modern fork (such as [FS-UAE](https://fs-uae.net/)) and drop this.

It looks like we do package FS-UAE ([link](https://search.nixos.org/packages?channel=25.05&show=fsuae&from=0&size=50&sort=relevance&type=packages&query=fsuae)), and it seems that no package depends on this one. So perhaps we can just drop this?
