From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv: 1.50.0 fails its test-suite on macOS, breaking nix-darwin builds
Date: Fri, 05 Sep 2025 14:38:21 +0000
Message-ID: <403235.c3258592196@nixpkgs.nixlore.dev>
In-Reply-To: <403235@nixpkgs.nixlore.dev>
References: <403235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403235#issuecomment-3258592196
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same starting last night, but on apple silicon. Took forever and build a ton of stuff then failed at libuv.

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source`
