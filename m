From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sat, 06 Jul 2024 18:03:22 +0000
Message-ID: <324452.c2211834727@nixpkgs.nixlore.dev>
In-Reply-To: <324452@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#issuecomment-2211834727
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That works fine. Is `qt5.callPackage` what packages in `pkgs/by-name/` are called by, though?

Honestly, I really don't know how it works or if there's something special with Qt5 apps and packaging. https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/fo/fooyin/package.nix#L55 This is a Qt6 package and it looks like it's just using `kdePackages`

Your method will work for sure, but I always see PRs that place in `by-name`. Definitely need someone more knowledgeable than me to help out here.
