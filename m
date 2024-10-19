From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zapzap
Date: Sat, 19 Oct 2024 07:26:23 +0000
Message-ID: <349696.c2423653321@nixpkgs.nixlore.dev>
In-Reply-To: <349696@nixpkgs.nixlore.dev>
References: <349696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349696#issuecomment-2423653321
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Seems to be fine on current `nixos-unstable` (since around 12h ago):~
edit: I was wrong about it, seems like it will be there only after next `nixos-unstable` update.
Current one tries to build `/nix/store/ypxw6ffp8mcm8jwg19mipfri7n79rlvs-zapzap-5.3.1.drv` and fails.
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.zapzap.x86_64-linux
https://hydra.nixos.org/build/275628060

Previous build failed on `python312Packages.pyqt6` (same as in your logs):
https://hydra.nixos.org/build/274825813
