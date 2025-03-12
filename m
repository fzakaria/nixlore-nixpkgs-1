From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Wed, 12 Mar 2025 15:56:32 +0000
Message-ID: <368929.c2718360406@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2718360406
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting two build errors

```
       > Building subPackage ./glalby
       > # github.com/getAlby/glalby-go/glalby
       > glalby/glalby.go:36:10: cannot define new methods on non-local type RustBuffer
       > glalby/glalby.go:40:10: cannot define new methods on non-local type RustBuffer
       > glalby/glalby.go:44:10: cannot define new methods on non-local type RustBuffer
       > glalby/glalby.go:48:10: cannot define new methods on non-local type RustBuffer
       > glalby/glalby.go:53:10: cannot define new methods on non-local type RustBuffer
       > glalby/glalby.go:60:10: cannot define new methods on non-local type RustBuffer
       For full logs, run 'nix log /nix/store/iv9var00yh1drsmjx3sp66y4fc8r83h5-glalby-go-95673c864d5954a6f78a24600876784b81af799f.drv'.
```
And similar for ldk-node-go
