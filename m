From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Wed, 05 Feb 2025 10:41:23 +0000
Message-ID: <356831.rc1942637292@nixpkgs.nixlore.dev>
In-Reply-To: <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1942637292
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/matlab/default.nix b/pkgs/applications/science/math/matlab/default.nix

How about moving them into the Name-Based Package Directory (`pkgs/by-name`)?

The layout could be

- pkgs/by-name/ma/matlab/package.nix
- pkgs/by-name/ma/matlab-package-manager/package.nix
- pkgs/by-name/ma/matlab-package-manager/fetcher.nix

And register `fetchFromMPM` inside `all-packages.nix`.
