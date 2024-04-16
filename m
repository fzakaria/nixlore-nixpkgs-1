From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Tue, 16 Apr 2024 01:24:24 +0000
Message-ID: <271534.r2002419609@nixpkgs.nixlore.dev>
In-Reply-To: <271534@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#pullrequestreview-2002419609
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lgtm, package builds and outputs correct version:
```sh
$ /nix/store/7j6za7z0lfcyx87cmi3534fvs5siyy4k-c3c-0.5.5/bin/c3c --version
C3 Compiler Version:       0.5.5 (prerelease)
Installed directory:       /nix/store/7j6za7z0lfcyx87cmi3534fvs5siyy4k-c3c-0.5.5/bin/
LLVM version:              17.0.6
LLVM default target:       x86_64-unknown-linux-gnu
```

Reviewed-by: tomodachi94 <tomodachi94@users.noreply.github.com>
