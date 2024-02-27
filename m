From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: update latestCompatibleLinuxPackages
Date: Tue, 27 Feb 2024 01:43:31 +0000
Message-ID: <291547.r1902362143@nixpkgs.nixlore.dev>
In-Reply-To: <291547@nixpkgs.nixlore.dev>
References: <291547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291547#pullrequestreview-1902362143
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code seems good and reasonable. I do not have an aarch64 machine, so only did `nix-build ---A pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_6.zfs` to test module build.

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
