From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.nanobind: disable check phase by default
Date: Fri, 28 Mar 2025 14:08:43 +0000
Message-ID: <393250.c2761477535@nixpkgs.nixlore.dev>
In-Reply-To: <393250@nixpkgs.nixlore.dev>
References: <393250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393250#issuecomment-2761477535
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your contribution @Sigmanificient and for your review @GaetanLepage. I have to admit that I still have to learn about the "passthru" functionality. Just to be clear how to run the tests in the future (when I upgrade the version): do I have to run `nix-build -A python3Packages.nanobind.passthru.tests.pytest` or can I run `nix-build -A python3Packages.nanobind` as before or something else?
