From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 18 Dec 2024 16:55:43 +0000
Message-ID: <321026.c2551830791@nixpkgs.nixlore.dev>
In-Reply-To: <321026@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#issuecomment-2551830791
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's something non-deterministic about it. I'm able to build babashka on my branch, on the machine that got the encoding error before.

This non-deterministic behavior was fixed a long time ago in `master` in `buildGraalvm` but your PR doesn't reflect those changes. Please update it to use the correct version of the file.
