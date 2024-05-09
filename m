From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geekbench: 6.2.0 -> 6.3.0
Date: Thu, 09 May 2024 18:18:27 +0000
Message-ID: <282939.c2103186316@nixpkgs.nixlore.dev>
In-Reply-To: <282939@nixpkgs.nixlore.dev>
References: <282939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282939#issuecomment-2103186316
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/w38xjwidbr5y81d6qy9fppby5jvj2l79-Geekbench-6.3.0-Linux.tar.gz.drv':
         specified: sha256-fbf01qa9wx3k9j8AEqv38fAM3F9tZOcnpH/wa/9rawQ=
            got:    sha256-AXJ5mXGc1RWnIkB13KtIdt7vKETEXowunzQZciQDnzs=
error: 1 dependencies of derivation '/nix/store/6wf536109mb9xyxggazq6nr6yzqg656j-geekbench-6.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wp6wn5scil73hcj1cym7cbhnlwqfzc5f-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/282939

1 package failed to build:
geekbench
```
