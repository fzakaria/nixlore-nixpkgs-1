From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.31.0 -> 0.31.1
Date: Wed, 26 Feb 2025 06:50:17 +0000
Message-ID: <385163.r2643299919@nixpkgs.nixlore.dev>
In-Reply-To: <385163@nixpkgs.nixlore.dev>
References: <385163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385163#pullrequestreview-2643299919
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested on aarch64-darwin

```bash
❯ nix build 'github:r-ryantm/nixpkgs/3edc29a5d9b5e171c37f5cb3ed11a2d250114c36#regal'

❯ ./result/bin/regal version                                                        
Version:    0.31.1
Go Version: go1.23.6
Platform:   darwin/arm64
Commit:     0.31.1
Timestamp:  unknown
Hostname:   unknown
```

LGTM :+1:

Reviewed-by: rinx <rinx@users.noreply.github.com>
