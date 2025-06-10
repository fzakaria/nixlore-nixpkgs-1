From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.34.0 -> 0.34.1
Date: Tue, 10 Jun 2025 11:41:43 +0000
Message-ID: <415481.r2913173973@nixpkgs.nixlore.dev>
In-Reply-To: <415481@nixpkgs.nixlore.dev>
References: <415481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415481#pullrequestreview-2913173973
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested on aarch64-darwin. LGTM

```bash
❯ nix build 'github:r-ryantm/nixpkgs/27bb1e699c247d6e72d54e4db5fcde5c9e0d4aef#regal'

❯ ./result/bin/regal version
Version:    0.34.1
Go Version: go1.24.3
Platform:   darwin/arm64
Commit:     0.34.1
Timestamp:  unknown
Hostname:   unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
