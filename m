From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gconf-3.2.6 and ORBit2-2.14.19 after staging-next 2024-12-04 #361878
Date: Sat, 28 Dec 2024 16:38:59 +0000
Message-ID: <367694.c2564376355@nixpkgs.nixlore.dev>
In-Reply-To: <367694@nixpkgs.nixlore.dev>
References: <367694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367694#issuecomment-2564376355
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'm using this (fork it to test without gconf2)
https://github.com/spiage/nix-yandex-browser
this version allows YB to use codecs, while [nixpkgs/pkgs/by-name/ya/yandex-browser/package.nix](https://github.com/NixOS/nixpkgs/blob/eda595acd85d7c8607994d3517a92fcb9211a5cd/pkgs/by-name/ya/yandex-browser/package.nix#L109) does not (and breaks with each upstream's version update for a long time to update package)
