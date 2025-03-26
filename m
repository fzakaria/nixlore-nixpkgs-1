From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.31.1 -> 0.32.0
Date: Wed, 26 Mar 2025 01:04:59 +0000
Message-ID: <393171.r2715585189@nixpkgs.nixlore.dev>
In-Reply-To: <393171@nixpkgs.nixlore.dev>
References: <393171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393171#pullrequestreview-2715585189
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

tested on aarch64-darwin

```bash
~                                                                                                                                                  09:56:22
❯ nix build 'github:r-ryantm/nixpkgs/a904142d566d3749b4b7f28c61bd85dbe9be82ef#regal'
❯ ./result/bin/regal version
Version:    0.32.0
Go Version: go1.24.1
Platform:   darwin/arm64
Commit:     0.32.0
Timestamp:  unknown
Hostname:   unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
