From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use 'buildGoModule' as input name
Date: Thu, 10 Apr 2025 12:53:59 +0000
Message-ID: <394058.c2792670101@nixpkgs.nixlore.dev>
In-Reply-To: <394058@nixpkgs.nixlore.dev>
References: <394058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394058#issuecomment-2792670101
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recommended workflow for Go package is to _not_ use `buildGoModule` and override with the proper version in `all-packages.nix`, according to [newly added docs](https://github.com/katexochen/nixpkgs/blob/master/pkgs/build-support/go/README.md).
