From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envfs: 1.0.6 -> 1.1.0
Date: Mon, 07 Apr 2025 08:02:32 +0000
Message-ID: <393419.rc2030674372@nixpkgs.nixlore.dev>
In-Reply-To: <393419.patch.e1eed33fd23b@nixpkgs.nixlore.dev>
References: <393419@nixpkgs.nixlore.dev> <393419.patch.e1eed33fd23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393419#discussion_r2030674372
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/envfs.nix b/nixos/tests/envfs.nix
> @@ -25,8 +25,6 @@ import ./make-test-python.nix (
>            "PATH= /usr/bin/env --version",
>            "PATH= test -e /usr/bin/sh",
>            "PATH= test -e /usr/bin/env",
> -          # no stat

$ nix-build --eval-system 'aarch64-linux' -A envfs.tests
/nix/store/j8mf0piamsbi379wc90x9ki84iffg75z-vm-test-run-envfs
