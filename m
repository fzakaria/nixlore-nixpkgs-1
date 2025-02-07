From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livepeer: 0.8.1 -> 0.8.2
Date: Fri, 07 Feb 2025 09:25:53 +0000
Message-ID: <376356.c2642398442@nixpkgs.nixlore.dev>
In-Reply-To: <376356@nixpkgs.nixlore.dev>
References: <376356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376356#issuecomment-2642398442
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `x86_64-darwin` with
```
Building subPackage ./cmd/livepeer_bench
# github.com/livepeer/go-livepeer/cmd/livepeer_bench
/nix/store/xjyip7f73zvpbld41qgj0jspka4624jr-go-1.23.5/share/go/pkg/tool/darwin_amd64/link: /nix/store/xjyip7f73zvpbld41qgj0jspka4624jr-go-1.23.5/share/go/pkg/tool/darwin_amd64/link: running strip failed: fork/exec /nix/store/xpksi86c4rasd60j0g0ymawf5d74y4hh-cctools-binutils-darwin-wrapper-1010.6/bin/strip: no such file or directory
/nix/store/xpksi86c4rasd60j0g0ymawf5d74y4hh-cctools-binutils-darwin-wrapper-1010.6/bin/strip -S $WORK/b001/exe/a.out
```
