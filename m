From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: Support `system.nix` by default
Date: Tue, 15 Oct 2024 00:07:58 +0000
Message-ID: <333788.c2412560651@nixpkgs.nixlore.dev>
In-Reply-To: <333788@nixpkgs.nixlore.dev>
References: <333788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333788#issuecomment-2412560651
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @infinisil I have force-updated the branch on my fork that I linked before. [permalink](https://github.com/amozeo/nixpkgs/tree/ec906113ced73d2368edeb3e96b8fd58cdd89225), [latest](https://github.com/amozeo/nixpkgs/tree/pkgs/nixos-rebuild/test-configuration-detection), [permalink diff](https://github.com/nixos/nixpkgs/compare/master...ec906113ced73d2368edeb3e96b8fd58cdd89225), [latest diff](https://github.com/infinisil/nixpkgs/compare/nixos-rebuild-improvements...amozeo:nixpkgs:pkgs/nixos-rebuild/test-configuration-detection). I want to make sure before I do something. Are you sure that I should make 4 separate pull requests for each feature that this batch of commits brings? These pull requests would be named:
> 
>     * nixos-{rebuild, install}: Support `system.nix` by default and improve configuration detection
> 
>     * lib/version-info-fixup: create
> 
>     * nixos-generate-config: Introduce templates
> 
>     * nixos-rebuild: Add test for configuration detection

Doesn't hurt to open the PR right now as all of them together, and then you can split them later if required.
