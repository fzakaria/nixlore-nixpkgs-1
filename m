From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: cleanup; move packages to `pkgs/by-name`; format via `nixfmt-rfc-style`
Date: Mon, 08 Jul 2024 15:35:23 +0000
Message-ID: <325128.c2214460795@nixpkgs.nixlore.dev>
In-Reply-To: <325128@nixpkgs.nixlore.dev>
References: <325128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325128#issuecomment-2214460795
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When we don't have consensus
> 
> [NixOS/rfcs#140](https://github.com/NixOS/rfcs/pull/140) (by-name structure) and [NixOS/rfcs#166](https://github.com/NixOS/rfcs/pull/166) (nixfmt-rfc-style) getting merged represents net community consensus. There is nothing to tread lightly here about, as this follows the guidelines/plans/whatever as written in this very repo. `@emilazy` quoted the relevant guideline for the former; for the latter, we already have CI enforcing the formatter on certain paths:
> 
> [nixos/nixpkgs@`d14441c`/.github/workflows/check-nix-format.yml#L37-L56](https://github.com/nixos/nixpkgs/blob/d14441cfe1bba01699cd614d6ef82cf6bc6aac22/.github/workflows/check-nix-format.yml#L37-L56)
> 
> So I'm not sure why you think there is a lack of consensus here.

I have to believe you are being intentionally obtuse here and I will therefore disengage, this is the second time you've managed to carefully misunderstand my entire argument. This is entirely a question of how, when and not if, and has always been this. The fact that we've agreed on that this will happen does not mean we've agreed on it happening this way, or that it will happen now. There was discussion around enabling the formatting lint in for example python. But they can do that because the python team is responsible for the python tree.

We obviously disagree as to whether or not this fits the "exception" for by-name migrations. But the main crux of the argument isn't that a package can or can't be moved. It's that _you_ might not the one who should be making that decision. I don't believe this light encouragement trumps giving that agency to our maintainers. You might believe something different.
