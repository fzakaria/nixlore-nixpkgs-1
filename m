From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: add extra passthru
Date: Sun, 15 Jun 2025 08:56:04 +0000
Message-ID: <412568.r2929050271@nixpkgs.nixlore.dev>
In-Reply-To: <412568@nixpkgs.nixlore.dev>
References: <412568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412568#pullrequestreview-2929050271
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM:
```
nix-repl> :p legacyPackages.x86_64-linux.linuxPackages_zen.kernel.passthru.updateScript
[
  /nix/store/8ky1s7q96lz5n6gpyb6gdsiqhxin6dfr-source/pkgs/os-specific/linux/kernel/update-zen.py
  "zen"
]
```

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
