From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: include systemd-boot-random-seed.service
Date: Wed, 28 Feb 2024 12:44:09 +0000
Message-ID: <292061.c1968907938@nixpkgs.nixlore.dev>
In-Reply-To: <292061@nixpkgs.nixlore.dev>
References: <292061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292061#issuecomment-1968907938
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you want to do that in another PR

A test might not be super trivial because of all the assumptions qemu-vm.nix and make-disk-image.nix make. I'd prefer to add a test separately so we don't hold up this important feature.
