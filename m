From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 11:02:59 +0000
Message-ID: <267640.c1817477261@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1817477261
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally brought back ``linux_testing_bcachefs`` from the dead and changed ``boot.kernelPackages`` back to ``pkgs.linuxPackages_testing_bcachefs`` to test the module changes.
The ``structuredExtraConfig`` assertion/check DOES work, and tests pass for both the local change and his PR's commits.
