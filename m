From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: add module changes and port tests from nixos-rebuild
Date: Wed, 11 Dec 2024 22:44:39 +0000
Message-ID: <363922.c2537354343@nixpkgs.nixlore.dev>
In-Reply-To: <363922@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922#issuecomment-2537354343
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me make sure that I did not break the `nixos-rebuild` tests that I modified.

@ofborg test nixos-rebuild-install-bootloader nixos-rebuild-specialisations nixos-rebuild-target-host
