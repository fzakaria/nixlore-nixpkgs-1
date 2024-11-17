From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12.compiler-rt: fix build race aarch64-darwin
Date: Sun, 17 Nov 2024 21:54:07 +0000
Message-ID: <356814.r2441235198@nixpkgs.nixlore.dev>
In-Reply-To: <356814@nixpkgs.nixlore.dev>
References: <356814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356814#pullrequestreview-2441235198
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream patch seems safe to backport and clearly addressing a build system race condition. I verified that the build on `aarch64-linux` still goes through, just in case.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
