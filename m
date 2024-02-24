From: "aquifolly" <aquifolly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sat, 24 Feb 2024 13:06:07 +0000
Message-ID: <291129.c1962359601@nixpkgs.nixlore.dev>
In-Reply-To: <291129@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#issuecomment-1962359601
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried to run this and got a mismatched hash

```
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
error: hash mismatch in fixed-output derivation '/nix/store/0ym3nzcv368j4yfv4r7d28f6540hrfyq-source.drv':
         specified: sha256-2hSaLWw57F19tSfgJvBgbqW52vCu8p/TmoybYzQEybE=
            got:    sha256-8aChH1YHb04tqRzsV1UGaIhUsUAPEN+/x9TrVbhUy5M=
error: 1 dependencies of derivation '/nix/store/dfi6c61iv9pqs08zgmw747b85ff1idlk-tic-80-1.1.2837.drv' failed to build
```
