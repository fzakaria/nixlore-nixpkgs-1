From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] redis: 7.2.3 -> 7.2.4
Date: Fri, 12 Jan 2024 23:10:44 +0000
Message-ID: <280372.r1819290927@nixpkgs.nixlore.dev>
In-Reply-To: <280372@nixpkgs.nixlore.dev>
References: <280372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280372#pullrequestreview-1819290927
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.11 for testing, built on macos 12 x86_64, nixos x86_64. Built `pkgsStatic`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants successfully. Built `passthru.tests`.

Reviewed-by: risicle <risicle@users.noreply.github.com>
