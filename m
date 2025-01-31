From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 31 Jan 2025 22:49:06 +0000
Message-ID: <369283.c2628526732@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2628526732
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should consider applying `lib.recurseIntoAttrs` to `pkgs.typstPackages` to make it `nix search`-able and allow the CI and nixpkgs-review to check them. (The current CI shows no package addition, which is incorrect.)
> 
> There should also be a way to override/extend them (e.g., `typstPackages.extend`), as packages inside depend on each other.
> 
> Tother with [#369283 (comment)](https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2613867448) , we could have a `pkgs/by-name/ty/typst/typst-packages-combined.nix` that looks like[...]

Updated the PR accordingly. Did not include a customized typst package set simply because there is no need of doing so for now (even if we do, it's going to be an empty set). However, the package-combined is there so it would be easy to extend the package set when necessary.
