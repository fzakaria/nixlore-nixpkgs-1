From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.torch: test torch.compile
Date: Sat, 20 Jul 2024 16:02:36 +0000
Message-ID: <328661.rc1685480217@nixpkgs.nixlore.dev>
In-Reply-To: <328661.patch.e863b5843a32@nixpkgs.nixlore.dev>
References: <328661@nixpkgs.nixlore.dev> <328661.patch.e863b5843a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328661#discussion_r1685480217
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/write-gpu-test-python.nix b/pkgs/development/cuda-modules/write-gpu-test-python.nix

I switched from `writers.writePython3Bin` to a simple `runCommand` because it was easier to override `python3Packages` this way. Either way I'll keep editing this thing
