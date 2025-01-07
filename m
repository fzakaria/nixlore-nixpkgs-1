From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Tue, 07 Jan 2025 18:37:09 +0000
Message-ID: <371242.c2575981470@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2575981470
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is Rosetta 2 weirdness (Hydra emulates `x86_64-darwin` on `aarch64-darwin`).

A very similar error now popped up in https://github.com/NixOS/nixpkgs/pull/371463#issuecomment-2575975419 for a postgres extension built via buildPgrxExtension, which runs postgresql / initdb as part of the build process.

This time it's on aarch64-darwin, so it doesn't seem to be Rosetta 2 related. Community builder also doesn't seem to be overloaded or so.

What else could be a reason / workaround / fix for this kind of failure?
