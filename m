From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sat, 06 Jul 2024 15:22:35 +0000
Message-ID: <324452.r2161544413@nixpkgs.nixlore.dev>
In-Reply-To: <324452@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#pullrequestreview-2161544413
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks great. Here are some changes I'll suggest: 

1) Move the default.nix and the patch files from `pkgs/games/arma3-unix-launcher` to `pkgs/by-name/ar/arma3-unix-launcher`, remove the change to all-packages.nix (This is the older methodology, and the newer one is what I'm suggesting) You'd also want to rename `default.nix` to `package.nix`.
2) DayZ build is working now, but it looks like it replaces arma3 instead of being an additional executable that is compiled. Are there build flags or steps that can be taken so that DayZ & Arma are built together and not overlapping each other?
