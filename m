From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Can't switch from "Library" to "Bottles" tab because `ca.desrt.dconf` dbus service is missing
Date: Tue, 28 Nov 2023 08:33:24 +0000
Message-ID: <270565.c1829333992@nixpkgs.nixlore.dev>
In-Reply-To: <270565@nixpkgs.nixlore.dev>
References: <270565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270565#issuecomment-1829333992
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thread below suggests this issue can (& should) be fixed by adding the option `programs.dconf.enable = true;` to your system `configuration.nix`.

https://github.com/nix-community/home-manager/issues/3113
