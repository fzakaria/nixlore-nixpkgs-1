From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.77.0 -> 1.77.1
Date: Thu, 20 Jun 2024 18:31:28 +0000
Message-ID: <321261.r2131105197@nixpkgs.nixlore.dev>
In-Reply-To: <321261@nixpkgs.nixlore.dev>
References: <321261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321261#pullrequestreview-2131105197
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, built successfully using 
```bash
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nom build github:nixos/nixpkgs/refs/pull/321261/merge#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.raycast --impure
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
