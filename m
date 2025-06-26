From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: support mkfs.ext4 -d with libarchive
Date: Thu, 26 Jun 2025 10:56:51 +0000
Message-ID: <408333.c3008072117@nixpkgs.nixlore.dev>
In-Reply-To: <408333@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333#issuecomment-3008072117
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should build on `aarch64-darwin`.
```
$ nix build github:usertam/nixpkgs/patch/e2fsprogs#e2fsprogs --print-out-paths
/nix/store/a9mp9afdrrw2chrd0lv6gn7pj1iw982m-e2fsprogs-1.47.2-bin
/nix/store/rx8j823w60zsy5ib2jgk83p5l858kdiq-e2fsprogs-1.47.2-man
```
