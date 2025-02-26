From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 22:45:17 +0000
Message-ID: <385366.c2686377885@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686377885
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I read the doc, it's supposedly not inheriting from the environment where you're running `nix-build`, but from the environment `nix-daemon` is running in.

I don't know how `nix-daemon` is configured on darwin.

These are some semi-relevant links:
https://github.com/NixOS/nixpkgs/issues/27535
https://github.com/NixOS/nix/issues/1472


Edit: I have asked around on Matrix and that specific path is supposed to be readable. Not 100% what's going on causing the issue.
