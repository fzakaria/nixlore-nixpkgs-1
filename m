From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [24.05] electron: fix update script, Add electron-chromedriver
Date: Thu, 25 Jul 2024 12:50:38 +0000
Message-ID: <329892.c2250245847@nixpkgs.nixlore.dev>
In-Reply-To: <329892@nixpkgs.nixlore.dev>
References: <329892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329892#issuecomment-2250245847
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-pick CI failure is due to resolved conflict in `pkgs/top-level/all-packages.nix`. The default `electron` versions differ between `nixos-unstable` and `nixos-24.05`.
