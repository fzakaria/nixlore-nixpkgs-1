From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] NixOS `apply` script
Date: Wed, 25 Sep 2024 10:26:50 +0000
Message-ID: <344407.c2373691563@nixpkgs.nixlore.dev>
In-Reply-To: <344407@nixpkgs.nixlore.dev>
References: <344407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344407#issuecomment-2373691563
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test installer.simple
@ofborg test nixos-rebuild-install-bootloader
@ofborg test nixos-rebuild-specialisations
@ofborg test nixos-rebuild-specialisations-legacy
@ofborg test nixos-rebuild-target-host
@ofborg test nixos-rebuild-target-host-legacy
@ofborg test non-switchable-system
@ofborg build nixosTests.apply
@ofborg test switchTest
@ofborg test switchTestNg
