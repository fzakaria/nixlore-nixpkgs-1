From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Sat, 20 Jan 2024 15:19:24 +0000
Message-ID: <279952.rc1460494339@nixpkgs.nixlore.dev>
In-Reply-To: <279952.rc1449685844@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.rc1449685844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1460494339
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix

https://github.com/NixOS/nixpkgs/pull/282236 appears to be the likely longer-term solution, but we can't rely on it until it went through staging
