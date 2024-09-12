From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: disable network access
Date: Thu, 12 Sep 2024 07:10:28 +0000
Message-ID: <341307.c2345442792@nixpkgs.nixlore.dev>
In-Reply-To: <341307@nixpkgs.nixlore.dev>
References: <341307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341307#issuecomment-2345442792
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed on `aarch64-darwin` - failed test for `kyua`: 
`error: builder for '/nix/store/62lizx9y3ra5zxppkwdj8jj97ryp8qy9-kyua-0.13-unstable-2024-01-22.drv' failed with exit code 1;`

Failed one test: 
`utils/signals/timer_test:multiprogram_and_expire_before_activations  ->  failed: Line 296: exp_items != items ([2, 1, 3] != [1, 2, 3])  [2.199s]`

Command: `nix build github:NixOS/nixpkgs/pull/341307/merge#tzdata`

[build.log](https://github.com/user-attachments/files/16974909/build.log)
