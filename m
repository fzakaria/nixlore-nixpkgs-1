From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 12:52:22 +0000
Message-ID: <267640.c1817501078@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1817501078
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>troubleshooting documentation in the manual

Maybe migration documentation for migrating to ``linux_testing`` make sense, but general bcachefs troubleshooting documentation is way out of scope for this PR.
I'm still confused on why though, especially since said migration documentation would basically just be to add ``boot.kernelPackages = lib.mkForce pkgs.linuxPackages_testing`` to the user's NixOS config.
