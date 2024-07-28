From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift-5.8
Date: Sun, 28 Jul 2024 00:28:47 +0000
Message-ID: <320900.c2254294074@nixpkgs.nixlore.dev>
In-Reply-To: <320900@nixpkgs.nixlore.dev>
References: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2254294074
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello swift-unwrapped maintainers @dduan @stephank @trepetti @Trundle 

on the nixpkgs staging-next branch, swift-unwrapped is currently failing to build on 3/4 platforms:
- https://hydra.nixos.org/job/nixpkgs/staging-next/swiftPackages.swift-unwrapped.aarch64-darwin ❌ 
- https://hydra.nixos.org/job/nixpkgs/staging-next/swiftPackages.swift-unwrapped.aarch64-linux ❌ 
- https://hydra.nixos.org/job/nixpkgs/staging-next/swiftPackages.swift-unwrapped.x86_64-darwin ❌ 
- https://hydra.nixos.org/job/nixpkgs/staging-next/swiftPackages.swift-unwrapped.x86_64-linux ✅ 

two of those platforms haven't had a successful build in almost 2 months :(

can you please take a look?
