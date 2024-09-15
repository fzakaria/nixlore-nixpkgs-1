From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: apply patch for CVE-2024-8096
Date: Sun, 15 Sep 2024 14:32:06 +0000
Message-ID: <342030.r2305372972@nixpkgs.nixlore.dev>
In-Reply-To: <342030@nixpkgs.nixlore.dev>
References: <342030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342030#pullrequestreview-2305372972
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patch looks correct, `nixpkgs-review` happy, macos 12 x86_64 & nixos x86_64. Built `curlWithGnuTls.tests.withCheck` on both platforms.

Also built `pkgsMusl.curlWithGnuTls.tests.withCheck`, `pkgsCross.aarch64-multiplatform.curlWithGnuTls`, `pkgsi686Linux.curlWithGnuTls.tests.withCheck`.

Reviewed-by: risicle <risicle@users.noreply.github.com>
