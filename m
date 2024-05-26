From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Sun, 26 May 2024 14:14:20 +0000
Message-ID: <314845.c2132238511@nixpkgs.nixlore.dev>
In-Reply-To: <314845@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#issuecomment-2132238511
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with `bionic`, and `aarch64-android` failed at building `compiler-rt-libc-aarch64-unknown-linux-android`, so I'm unable to test that platform.

Since `pkgsCross.aarch64-android.stdenv.hostPlatform.isGnu` is `false`, you have the same condition for taking musl as it was before. So should be good?
