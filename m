From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rtl8821ce
Date: Fri, 30 May 2025 13:47:12 +0000
Message-ID: <412107.c2922448453@nixpkgs.nixlore.dev>
In-Reply-To: <412107@nixpkgs.nixlore.dev>
References: <412107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412107#issuecomment-2922448453
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure is most probably related to Linux 6.15, and can be reproduced with `nix -L build github:nixos/nixpkgs/nixos-25.05#linuxPackages_6_15.rtl8821ce`. 

Replacing `6_15` with `6_14` makes the build succeed.
