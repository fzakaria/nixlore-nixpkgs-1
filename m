From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16.libunwind: fix aarch64-android build
Date: Sun, 24 Aug 2025 15:59:54 +0000
Message-ID: <321586.c3218205527@nixpkgs.nixlore.dev>
In-Reply-To: <321586@nixpkgs.nixlore.dev>
References: <321586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321586#issuecomment-3218205527
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libunwind part of this is still relevant, though it may not be what we want to do because it doesn't work with `pkgsCross.aarch64-android.hello` as seen above. https://github.com/NixOS/nixpkgs/issues/431479
