From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.32.0 -> 0.33.1
Date: Wed, 23 Apr 2025 03:39:06 +0000
Message-ID: <401008.r2785850782@nixpkgs.nixlore.dev>
In-Reply-To: <401008@nixpkgs.nixlore.dev>
References: <401008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401008#pullrequestreview-2785850782
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

successfully built on aarch64-darwin. LGTM

```bash
~                                                                                                                                                  12:30:08
❯ nix build 'github:r-ryantm/nixpkgs/c287093332d75edbbc76b8199cef83fc8d6b4e47#regal'

~                                                                                                                                                  12:36:58
❯ ./result/bin/regal version
Version:    0.33.1
Go Version: go1.24.2
Platform:   darwin/arm64
Commit:     0.33.1
Timestamp:  unknown
Hostname:   unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
