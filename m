From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 2.0.3
Date: Tue, 11 Jun 2024 20:12:34 +0000
Message-ID: <276539.c2161531679@nixpkgs.nixlore.dev>
In-Reply-To: <276539@nixpkgs.nixlore.dev>
References: <276539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276539#issuecomment-2161531679
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/319126 which is working for me on actual hardware (x86_64 laptop, aarch64 pinephone, armv7 chromebook). i tried to run the nix tests with `nix-build -A nixosTests.systemd-initrd-luks-unl0kr`, but nix says i need a builder with the `kvm` feature for that. pretty low on my own priorities to figure that one out and show that it works in a virtual environment when i already have it working on the device in my hand...
