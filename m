From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: Add erlang_27 as runtime dependency
Date: Sun, 27 Oct 2024 04:33:39 +0000
Message-ID: <351458.c2439841546@nixpkgs.nixlore.dev>
In-Reply-To: <351458@nixpkgs.nixlore.dev>
References: <351458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351458#issuecomment-2439841546
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please undo the formatting, this shouldn't be included in standard PRs.
> 
> The package should take `erlang` as an attribute and if a different version than default is needed it should be set in all-packages. See https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults

Thanks for the review!

I reverted formatting changes. I added an input argument, but instead of calling with `erlang_26` from all-packages.nix (which should be done away with, really) I added default value in default.nix itself. IMO this is more discoverable for future updates, but advice welcome.
