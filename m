From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep2nix: remove
Date: Sun, 09 Jun 2024 20:18:18 +0000
Message-ID: <318607.c2156770859@nixpkgs.nixlore.dev>
In-Reply-To: <318607@nixpkgs.nixlore.dev>
References: <318607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318607#issuecomment-2156770859
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should at least wait with the `dep2nix` removal until we remove `buildGoPackage`. Currently, there are still packages in nixpkgs that have deps files generated with `dep2nix`. Also we should give downstream users of `buildGoPackage`/`dep2nix` time to migrate (which will only start after we set a deprecation notice, as they won't get notified otherwise).

Perfectly fine to me.
