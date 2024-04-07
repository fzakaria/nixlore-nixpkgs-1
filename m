From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] nghttp2: backport the fix for CVE-2024-28182
Date: Sun, 07 Apr 2024 23:25:23 +0000
Message-ID: <302390.c2041643202@nixpkgs.nixlore.dev>
In-Reply-To: <302390@nixpkgs.nixlore.dev>
References: <302390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302390#issuecomment-2041643202
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see what you did.

Patch checks out, cherry-picked to release-23.11 for testing, built `passthru.tests`, `curl.tests.withCheck`, `curlFull.tests.withCheck` on macos 12 x86_64 & nixos x86_64 with no new failures reported. Same for `pkgsStatic` & `pkgsi686Linux` variants. Built on aarch64-linux.
