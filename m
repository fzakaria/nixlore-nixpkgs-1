From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: add writeGo[Bin]
Date: Sat, 28 Jun 2025 08:31:19 +0000
Message-ID: <420707.r2968452222@nixpkgs.nixlore.dev>
In-Reply-To: <420707@nixpkgs.nixlore.dev>
References: <420707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420707#pullrequestreview-2968452222
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on aarch64-darwin with relaxed sandbox:

```
nix build -L github:Moraxyc/nixpkgs/add-writego#tests.writers.bin.go
nix build -L github:Moraxyc/nixpkgs/add-writego#tests.writers.wrapping.go
```

Reviewed-by: Prince213 <Prince213@users.noreply.github.com>
