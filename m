From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] libtiff: patch for CVE-2023-40745 & CVE-2023-41175
Date: Wed, 01 Nov 2023 00:44:15 +0000
Message-ID: <264613.c1788227927@nixpkgs.nixlore.dev>
In-Reply-To: <264613@nixpkgs.nixlore.dev>
References: <264613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264613#issuecomment-1788227927
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to release-23.05 for testing, `passthru.tests` build happily, macos 10.15 & nixos x86_64. `pkgsCross.aarch64-multiplatform` and `pkgsi686Linux` variants build.
