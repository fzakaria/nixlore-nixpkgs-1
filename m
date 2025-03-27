From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Thu, 27 Mar 2025 07:05:50 +0000
Message-ID: <387072.c2756951097@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2756951097
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We, the Steering Committee, support explicitly writing down style rules and implementing automated linters for them, where possible. There will always be some unforeseen situations where someone has a strong gut instinct, but issues that come up repeatedly should be documented.

If you find yourself making a style critique many times, please PR it to the [style guide](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) to codify the rule in order. Making the same criticism without any attempt to codify the underlying rule is bound to lead to greater conflict.

The SC also recognizes the need for clearer ownership of the style guide for Nixpkgs. This is yet another motivation for creating an overarching Nixpkgs team, and we will strive to establish it.

Provisionally, SC would defer to the maintainers of [nixpkgs-vet](https://github.com/NixOS/nixpkgs-vet) as the group with the most applicable expertise and interest. Since there might be some overlap of interest, @NixOS/nix-formatting team might also be consulted in cases where formatting is a relevant, though general linting is out of scope for them per [RFC166](https://github.com/NixOS/rfcs/pull/166).

If you are interested in joining a Nixpkgs team, please [contact us](https://github.com/NixOS/org/blob/b433b5f9a071fe48299f6feed41c4fee31fb854f/doc/governance.md#governance).
