From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python314: add zstd dependency
Date: Wed, 21 May 2025 09:09:07 +0000
Message-ID: <409307.c2897197111@nixpkgs.nixlore.dev>
In-Reply-To: <409307@nixpkgs.nixlore.dev>
References: <409307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409307#issuecomment-2897197111
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not that experienced in compiling software yet. When testing the `compression.zstd` import on a GitHub macOS action, it doesn't seem to detect the zstd library. It could be some GitHub workflow weirdness, or something different. There are a few things to notice:

```
  /nix/store/bh18spw9agz58x6sycrkpr4piam7jb1d-zstd-1.5.7
  /nix/store/qh89f5cm8fzy6wbk55wiinbds78v637d-zstd-1.5.7-bin
  /nix/store/fyy4yv9a6bka5hcxyzpv64wjm5rwlwa7-zstd-1.5.7-dev
...
checking for pkg-config... no
...
checking for libzstd >= 1.4.5... no
...
checking for stdlib extension module _zstd... missing
```
