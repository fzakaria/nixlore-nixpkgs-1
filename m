From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.7.5 -> 1.8.3
Date: Sun, 10 Nov 2024 12:12:00 +0000
Message-ID: <354830.c2466710646@nixpkgs.nixlore.dev>
In-Reply-To: <354830@nixpkgs.nixlore.dev>
References: <354830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354830#issuecomment-2466710646
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will work on adding
- [x] an update script
  - nix-prefetch fails with goModules
  - nix-update gives wrong hash with goModules
  - build failure and get hash approach

- Will open a new pr for these
  - a nixos module
  - a nixos test
