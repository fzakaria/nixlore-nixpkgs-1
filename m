From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.05] vips: 8.14.2 -> 8.14.4
Date: Wed, 29 Nov 2023 22:01:29 +0000
Message-ID: <268569.r1756292765@nixpkgs.nixlore.dev>
In-Reply-To: <268569@nixpkgs.nixlore.dev>
References: <268569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268569#pullrequestreview-1756292765
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No new failures, played a bit with `imgproxy` everything seems fine.

Result of `nixpkgs-review pr 268569` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- rubyPackages_2_7.ruby-vips

  33 packages built:

- faircamp
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- imaginary
- imgproxy
- joplin
- nip2
- python310Packages.pyvips
- python310Packages.pyvips.dist
- python310Packages.pyvista
- python310Packages.pyvista.dist
- python310Packages.scooby
- python310Packages.scooby.dist
- python310Packages.sfepy
- python310Packages.sfepy.dist
- python311Packages.pyvips
- python311Packages.pyvips.dist
- python311Packages.pyvista
- python311Packages.pyvista.dist
- python311Packages.scooby
- python311Packages.scooby.dist
- qq
- rubyPackages.ruby-vips (rubyPackages_3_1.ruby-vips)
- rubyPackages_3_0.ruby-vips
- rubyPackages_3_2.ruby-vips
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vipsdisp
- ytfzf

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
