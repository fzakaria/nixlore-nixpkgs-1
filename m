From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Sun, 04 Aug 2024 11:28:11 +0000
Message-ID: <314998.c2267508071@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2267508071
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be nice to append something to pname for userOnly?

Absoutey. Added `-user`.

```
nix eval --raw .#legacyPackages.x86_64-linux.pkgsStatic.qemu-user.drvPath
/nix/store/ris5n3d5jd3x2vm1i4fiw0sp382qz7d9-qemu-user-static-x86_64-unknown-linux-musl-9.0.2.drv
```

Falls into place nicely. :) (Did require a rebase on master though.)
