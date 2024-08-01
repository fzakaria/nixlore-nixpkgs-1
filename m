From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbeaver-bin fails to start in master branch
Date: Thu, 01 Aug 2024 22:00:59 +0000
Message-ID: <330889.c2264085904@nixpkgs.nixlore.dev>
In-Reply-To: <330889@nixpkgs.nixlore.dev>
References: <330889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330889#issuecomment-2264085904
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this in flake:
inputs.dbeaver-last.url = "github:nixos/nixpkgs/4d10225ee46c0ab16332a2450b493e0277d1741a";
and in environment.systemPackages:
inputs.dbeaver-last.legacyPackages.x86_64-linux.pkgs.dbeaver-bin

i.e. last commit with worked dbeaver-bin
