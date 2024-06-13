From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-lib test `pkgs/top-level/release-attrpaths-superset.nix` infinite recurses on eval-system=aarch64-darwin
Date: Thu, 13 Jun 2024 17:30:07 +0000
Message-ID: <319147.c2166398589@nixpkgs.nixlore.dev>
In-Reply-To: <319147@nixpkgs.nixlore.dev>
References: <319147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319147#issuecomment-2166398589
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps also check [the original PR](https://github.com/NixOS/nixpkgs/pull/269356/files) that added this feature. You might need to sprinkle some more `__attrsFailEvaluation` in a similar way
