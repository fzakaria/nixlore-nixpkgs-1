From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Wed, 13 Nov 2024 16:50:07 +0000
Message-ID: <354823.c2474180322@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2474180322
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Specifying `refs/tags/...` is more precise, and leaves the derivation safe
> against such a change

Oh, I understood this one just now. Checking how github forms download links
for branches and tags, and then skimming over `fetchFromGitHub` source
clarified [1].

Thanks, fixed!

[1]: https://github.com/NixOS/nixpkgs/blob/4ac89e5e22d3e225057d90824618feeb7059947d/pkgs/build-support/fetchgithub/default.nix
