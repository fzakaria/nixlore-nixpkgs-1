From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.3 -> 7.2.4
Date: Thu, 11 Jan 2024 22:56:26 +0000
Message-ID: <280117.c1888097951@nixpkgs.nixlore.dev>
In-Reply-To: <280117@nixpkgs.nixlore.dev>
References: <280117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280117#issuecomment-1888097951
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested when still on master. Builds, macos 12 x86_64. `passthru.tests` passes nixos x86_64. `pkgsStatic`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants build.
