From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: move to `pkgs/by-name`
Date: Sun, 09 Feb 2025 11:27:51 +0000
Message-ID: <380568.c2646186098@nixpkgs.nixlore.dev>
In-Reply-To: <380568@nixpkgs.nixlore.dev>
References: <380568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380568#issuecomment-2646186098
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply moving the files is not enough as it is using `libsForQt5.callPackage` instead of regular `callPackage` in `all-packages.nix`: https://github.com/NixOS/nixpkgs/blob/7a73722146c1b99aecde8220d2b21b4697f0c22e/pkgs/top-level/all-packages.nix#L1368
