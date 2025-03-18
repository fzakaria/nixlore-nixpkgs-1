From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 18 Mar 2025 12:32:44 +0000
Message-ID: <369283.r2694350715@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#pullrequestreview-2694350715
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to build `nix-build -A typstPackages --keep-going` and I get a hash mismatch on every single derivation. This is the case on both Darwin and NixOS. I tried with both Nix 2.3 and Nix 2.26.3 (`nixVersions.minimum` and `nixVersions.nix_2_26`).

I want to merge this, but ... I need to see it build! 🙂
