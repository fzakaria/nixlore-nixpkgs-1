From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Thu, 16 Jan 2025 05:28:30 +0000
Message-ID: <369283.rc1917771353@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1917771353
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/typst-packages.nix b/pkgs/top-level/typst-packages.nix

Since the Typst packages don't depend on `typst` (contrary to `python3Packages`, which depends on `python3`), how about placing them under `pkgs/by-name` like usual packages?
