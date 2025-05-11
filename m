From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ferretdb: 1.24.0 -> 2.2.0, init intelrdfpmathlib, init documentdb-ferretdb
Date: Sun, 11 May 2025 18:30:01 +0000
Message-ID: <395216.c2870041071@nixpkgs.nixlore.dev>
In-Reply-To: <395216@nixpkgs.nixlore.dev>
References: <395216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395216#issuecomment-2870041071
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/ferretdb.nix also be updated?

True, but I'm trying to get it to work in the nixosTest first. Afterwards, I'll look into rewriting the module to remove sqlite support and probably also remove support for remote postgresql servers, since it makes little sense with the documentdb extension being fine tuned to match the ferretdb version.
