From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: corretto19 has wrong `meta.position` (maybe related to usage of `overrideAttrs`?)
Date: Tue, 05 Dec 2023 09:03:42 +0000
Message-ID: <272142.c1840308790@nixpkgs.nixlore.dev>
In-Reply-To: <272142@nixpkgs.nixlore.dev>
References: <272142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272142#issuecomment-1840308790
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:arrow_up: I left some context in the [NixOS/nix issue](https://github.com/NixOS/nix/issues/9540) mentioned above. I realize that the actual problem is [here](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/compilers/openjdk/17.nix#L185), i.e. the OpenJDK derivations define their `pos` and these get inherited then.
