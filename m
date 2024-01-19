From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: 2.7 -> 2.7-unstable-2023-12-16
Date: Fri, 19 Jan 2024 20:59:57 +0000
Message-ID: <275054.c1901107015@nixpkgs.nixlore.dev>
In-Reply-To: <275054@nixpkgs.nixlore.dev>
References: <275054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275054#issuecomment-1901107015
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems darwin has issues though. The x64_86 [is also broken with the same error on hydra](https://hydra.nixos.org/build/246465135),  but aarch64 has a new error:

```
error: builder for '/nix/store/yzxh9822j8j3fi0gz1f4x5iga4w5g568-bochs-2.7-unstable-2023-12-16.drv' failed to produce output path for output 'lib' at '/nix/store/k2sjdmvzm88fa2qld00bdlxm72sx6pa0-bochs-2.7-unstable-2023-12-16-lib'
```
