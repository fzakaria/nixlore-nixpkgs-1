From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Wed, 14 May 2025 07:17:56 +0000
Message-ID: <355847.c2878999394@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2878999394
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the `perlPackages` attrset  gets removed during ci and hydra eval, so there is not even a chance for ci to check it, but the versioned `perl*Packages` should still be checked.

https://github.com/NixOS/nixpkgs/blob/3c5ac8ecfa2c25e33cbf31c6ddd0f5a9f2acec13/pkgs/top-level/release.nix#L406
