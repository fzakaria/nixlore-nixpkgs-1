From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sun, 27 Oct 2024 13:48:43 +0000
Message-ID: <348588.c2440031292@nixpkgs.nixlore.dev>
In-Reply-To: <348588@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#issuecomment-2440031292
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failed on aarch64-linux. I don't know how I can fix it as I don't have access to one.

can I emulate it? I know I can do `nix-build -A pkgsCross.aarch64-multiplatform.odoo` for e.g. but does it work with tests?

edit: ran `nix-build -A pkgsCross.aarch64-multiplatform.nixosTests.swapspace` but I doubt it will equate to a real aarch64 machine
edit2: it has been 20mins since I saw nixos stage 1. It is unusable, I will try to find a different way to access an aarch64-linux.

- [x] Also forgot to update swapspace package to include the test in its passthru.tests
