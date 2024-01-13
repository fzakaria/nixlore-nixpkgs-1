From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sat, 13 Jan 2024 03:17:47 +0000
Message-ID: <276050.c1890275664@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1890275664
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yubioath-flutter` fails due to `pngquant` failing on upstream on aarch64-linux (tested with `nix build github:nixos/nixpkgs#pngquant --system aarch64-linux`). So not related to this PR :)
