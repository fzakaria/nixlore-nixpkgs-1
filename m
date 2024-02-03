From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-02-03
Date: Sat, 03 Feb 2024 17:05:44 +0000
Message-ID: <285983.c1925396595@nixpkgs.nixlore.dev>
In-Reply-To: <285983@nixpkgs.nixlore.dev>
References: <285983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285983#issuecomment-1925396595
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`pkgsi686Linux.coreutils`](https://hydra.nixos.org/build/248417723):
```
-du: cannot access: Too many levels of symbolic links
+du: cannot read directory: Too many levels of symbolic links
FAIL tests/du/long-sloop.sh (exit status: 1)
```
I fail to reproduce that.  Could that be an impurity based on host's kernel version?
