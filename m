From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stig
Date: Wed, 13 Mar 2024 10:45:18 +0000
Message-ID: <295532.c1994087948@nixpkgs.nixlore.dev>
In-Reply-To: <295532@nixpkgs.nixlore.dev>
References: <295532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295532#issuecomment-1994087948
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The different experience you get with `nix-shell` vs `nix-build` is a problem in your Nix environment - probably an old version of nixpkgs you use for `nix-shell` vs how you build "your config". However the test failing mark this package is now completely broken. See also discussion with upstream at: https://github.com/rndusr/stig/issues/214 . I opened https://github.com/NixOS/nixpkgs/pull/295578 that marks stig as broken, and it will close this issue when merged.
