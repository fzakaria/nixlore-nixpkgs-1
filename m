From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Fri, 12 Jan 2024 01:54:54 +0000
Message-ID: <279952.rc1449687225@nixpkgs.nixlore.dev>
In-Reply-To: <279952.rc1449685844@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.rc1449685844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1449687225
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix

This would be a string rather than a derivation, and it'd be a store path with the `aarch64-blahblah/lib` suffix
