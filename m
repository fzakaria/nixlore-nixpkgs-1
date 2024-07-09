From: "nokazn" <nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: 0.37.2 -> 0.38.0
Date: Tue, 09 Jul 2024 00:04:35 +0000
Message-ID: <325432.r2164636556@nixpkgs.nixlore.dev>
In-Reply-To: <325432@nixpkgs.nixlore.dev>
References: <325432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325432#pullrequestreview-2164636556
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK

installing golang
```sh
└❯ ./results/proto/bin/proto --version
proto 0.38.0

└❯ ./results/proto/bin/proto list go
No versions installed


└❯ ./results/proto/bin/proto install go
Go 1.22.5 has been installed to ~/.proto/tools/go/1.22.5!

└❯ ./results/proto/bin/proto list go
1.22.5

└❯ ./results/proto/bin/proto uninstall go
✔ Purge all of Go at ~/.proto/tools/go? · yes
Purged Go

└❯ ./results/proto/bin/proto list go
No versions installed
```

Reviewed-by: nokazn <nokazn@users.noreply.github.com>
