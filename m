From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.30.2 -> 0.31.0
Date: Thu, 13 Feb 2025 01:53:20 +0000
Message-ID: <381359.r2613630188@nixpkgs.nixlore.dev>
In-Reply-To: <381359@nixpkgs.nixlore.dev>
References: <381359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381359#pullrequestreview-2613630188
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested on aarch64-darwin. LGTM!

```bash
❯ nix build 'github:r-ryantm/nixpkgs/3075f3ca5d8e5721f524b13cd756f45192ddd012#regal'

❯ ./result/bin/regal version  
Version:    0.31.0
Go Version: go1.23.5
Platform:   darwin/arm64
Commit:     0.31.0
Timestamp:  unknown
Hostname:   unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
