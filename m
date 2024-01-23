From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthly: 0.7.23 -> 0.8.0
Date: Tue, 23 Jan 2024 13:11:08 +0000
Message-ID: <283196.r1838758963@nixpkgs.nixlore.dev>
In-Reply-To: <283196@nixpkgs.nixlore.dev>
References: <283196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283196#pullrequestreview-1838758963
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of building and running:
```
❯ ./result/bin/earthly --version
earthly version v0.8.0 v0.8.0 linux/amd64; NixOS 24.05 (Uakari)
```
Would be nice if we could merge https://github.com/NixOS/nixpkgs/pull/283168 to automate this check on all supported platforms.

Reviewed-by: konradmalik <konradmalik@users.noreply.github.com>
