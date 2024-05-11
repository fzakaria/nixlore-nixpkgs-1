From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tests fails on macOS, even with a remote builder configured
Date: Sat, 11 May 2024 03:48:37 +0000
Message-ID: <304580.c2105522923@nixpkgs.nixlore.dev>
In-Reply-To: <304580@nixpkgs.nixlore.dev>
References: <304580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304580#issuecomment-2105522923
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so this *might* be an issue with the fact that these tests use `nixos/tests/make-test-python.nix` rather than `pkgs.nixosTest`.  I only verified that the `pkgs.nixosTest` path works correctly, but the `make-test-python.nix` entrypoint might need additional work.
