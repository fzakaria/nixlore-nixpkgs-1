From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_23
Date: Sun, 20 Apr 2025 08:15:29 +0000
Message-ID: <400235.c2817056776@nixpkgs.nixlore.dev>
In-Reply-To: <400235@nixpkgs.nixlore.dev>
References: <400235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400235#issuecomment-2817056776
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://hydra.nixos.org/build/294468001

This shows only one test failure (`test/parallel/test-module-loading-error.js`) which has been solved by https://github.com/NixOS/nixpkgs/pull/396958 – let's backport that: https://github.com/NixOS/nixpkgs/pull/400290
