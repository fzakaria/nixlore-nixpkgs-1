From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hspec-discover-2.7.10
Date: Wed, 18 Sep 2024 04:15:49 +0000
Message-ID: <340320.c2357459558@nixpkgs.nixlore.dev>
In-Reply-To: <340320@nixpkgs.nixlore.dev>
References: <340320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340320#issuecomment-2357459558
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related https://github.com/NixOS/nixpkgs/blob/6a4de5f83d386e33ea3d219b58660b3e9381f728/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix#L125-L127
```
  # Without this revert, test suites using tasty fail with:
  # ReferenceError: h$getMonotonicNSec is not defined
  # https://github.com/UnkindPartition/tasty/pull/345#issuecomment-1538216407
```
