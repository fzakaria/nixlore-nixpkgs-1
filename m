From: "nokazn" <nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: 0.36.2 -> 0.37.1
Date: Sun, 23 Jun 2024 06:58:35 +0000
Message-ID: <321672.r2134140481@nixpkgs.nixlore.dev>
In-Reply-To: <321672@nixpkgs.nixlore.dev>
References: <321672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321672#pullrequestreview-2134140481
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

works also in aarch64-darwin.

installing & uninstalling golang
```sh
└❯ ./results/proto/bin/proto --version
proto 0.37.1

└❯ ./results/proto/bin/proto list go
No versions installed

└❯ ./results/proto/bin/proto install go
Go 1.22.4 has been installed to ~/.proto/tools/go/1.22.4!

└❯ ./results/proto/bin/proto list go
1.22.4

└❯ ./results/proto/bin/proto uninstall go
✔ Purge all of Go at ~/.proto/tools/go? · yes
Purged Go

└❯ ./results/proto/bin/proto list go
No versions installed
```

Reviewed-by: nokazn <nokazn@users.noreply.github.com>
