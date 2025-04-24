From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2025-04-14 -> 2025-04-21
Date: Thu, 24 Apr 2025 12:44:50 +0000
Message-ID: <401330.r2791022064@nixpkgs.nixlore.dev>
In-Reply-To: <401330@nixpkgs.nixlore.dev>
References: <401330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401330#pullrequestreview-2791022064
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package outputs look good and I am able to run the binaries on `x86_64-linux` and `aarch64-linux`.

This might be a good opportunity to clean up the package to get rid of `rec` and `with lib;`, but that can also be done in a separate PR.

Reviewed-by: illdefined <illdefined@users.noreply.github.com>
