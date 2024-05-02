From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: panic: must be called from a bundle
Date: Thu, 02 May 2024 19:19:03 +0000
Message-ID: <299469.c2091356961@nixpkgs.nixlore.dev>
In-Reply-To: <299469@nixpkgs.nixlore.dev>
References: <299469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299469#issuecomment-2091356961
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried to bump the package to 7.53.0 but got 
```
go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
go: downloading modernc.org/token v1.1.0
go: downloading lukechampine.com/uint128 v1.2.0
go: downloading modernc.org/strutil v1.1.3
buildPhase completed in 45 seconds
Running phase: installPhase
error: illegal path references in fixed-output derivation '/nix/store/2n4s53jfgxr0d1nk404cmy8aggk4mnc0-datadog-agent-7.53.0-go-modules.drv'
note: keeping build directory '/tmp/nix-build-datadog-agent-7.53.0-go-modules.drv-1'
error: 1 dependencies of derivation '/nix/store/pv5ra379zr7sqi1jrm5ypvncsv9c78xc-datadog-agent-7.53.0.drv' failed to build
```
