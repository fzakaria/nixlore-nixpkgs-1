From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.33.1 -> 0.34.0
Date: Sat, 31 May 2025 02:07:17 +0000
Message-ID: <412450.r2883100148@nixpkgs.nixlore.dev>
In-Reply-To: <412450@nixpkgs.nixlore.dev>
References: <412450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412450#pullrequestreview-2883100148
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

successfully built on aarch64-darwin. LGTM

```bash
❯ nix build 'github:r-ryantm/nixpkgs/df2e488e87bf1c377866a80f3b978c78534891b3#regal'

~                                                                                                                                                                                                                     1m 30s 11:05:44
❯ ./result/bin/regal version
Version:    0.34.0
Go Version: go1.24.3
Platform:   darwin/arm64
Commit:     0.34.0
Timestamp:  unknown
Hostname:   unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
