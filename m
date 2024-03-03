From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add electron-chromedriver
Date: Sun, 03 Mar 2024 00:33:35 +0000
Message-ID: <291414.c1974959095@nixpkgs.nixlore.dev>
In-Reply-To: <291414@nixpkgs.nixlore.dev>
References: <291414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291414#issuecomment-1974959095
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @yu-re-ka, I downloaded the binary instead of building from source because I used the existing nix `chromedriver` derivation, which does the same, as a template. This binary is included in the regular releases of electron, but I don't see anywhere in the nix `electron` derivation where it is exposed or would be. I am relatively new to nix though, so I might be missing something. If there is a clear/simple way to expose the `chromedriver` binary from the underlying `electron` derivation, please point me in the right direction and I'd be happy to open a PR for that instead of this.

As a side note: I started writing this because I needed a chromedriver binary that runs of `aarch64-linux` without building from source because I don't have very powerful hardware. I realized there exists an [electron-chromedriver npm package](https://www.npmjs.com/package/electron-chromedriver) and wanted to write something similar for nixpkgs. If there is a better way to achieve this, do let me know. Thanks for the review
