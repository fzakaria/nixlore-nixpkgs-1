From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] libarchive: apply patch for CVE-2024-26256 and ZIP OOB
Date: Sun, 28 Apr 2024 20:48:56 +0000
Message-ID: <307311.c2081650228@nixpkgs.nixlore.dev>
In-Reply-To: <307311@nixpkgs.nixlore.dev>
References: <307311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307311#issuecomment-2081650228
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches LGTM, cherry-picked to `release-23.11` for testing, build `passthru.tests` on macos 12 x86_64 & nixos x86_64. Built `pkgsStatic`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants.
