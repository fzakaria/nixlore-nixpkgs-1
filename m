From: "nokazn" <nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: 0.35.0 -> 0.35.1
Date: Tue, 14 May 2024 08:21:42 +0000
Message-ID: <311501.r2054632246@nixpkgs.nixlore.dev>
In-Reply-To: <311501@nixpkgs.nixlore.dev>
References: <311501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311501#pullrequestreview-2054632246
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```sh
└❯ ./results/proto/bin/proto --version
proto 0.35.1

└❯ ./results/proto/bin/proto list go
No versions installed

└❯ ./results/proto/bin/proto install go
Go 1.22.3 has been installed to ~/.proto/tools/go/1.22.3!

└❯ ./results/proto/bin/proto list go
1.22.3

└❯ ./results/proto/bin/proto uninstall go
✔ Purge all of Go at ~/.proto/tools/go? · yes
Purged Go
```

looks to work correctly in aarch64-darwin.

Reviewed-by: nokazn <nokazn@users.noreply.github.com>
