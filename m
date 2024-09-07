From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shaka-packager: 2.6.1 -> 3.2.0
Date: Sat, 07 Sep 2024 09:16:54 +0000
Message-ID: <301846.c2335128848@nixpkgs.nixlore.dev>
In-Reply-To: <301846@nixpkgs.nixlore.dev>
References: <301846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301846#issuecomment-2335128848
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to pkgs/by-name to allow future updates using the nixpkgs-merge-bot (the package is still included in `all-packages.nix` to pin `abseil-cpp` while still allowing easy override).
