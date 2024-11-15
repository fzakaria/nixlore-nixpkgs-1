From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 9.0.1 -> 9.0.2, forgejo-lts: 7.0.10 -> 7.0.11
Date: Fri, 15 Nov 2024 20:49:38 +0000
Message-ID: <356277.c2479902653@nixpkgs.nixlore.dev>
In-Reply-To: <356277@nixpkgs.nixlore.dev>
References: <356277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356277#issuecomment-2479902653
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vm tests pass on x86_64-linux
```
nix-build -A forgejo.passthru.tests -A forgejo-lts.passthru.tests
/nix/store/xh0pwbllvpmyw1mvhkrv6n7y76ypj3hd-vm-test-run-forgejo-mysql
/nix/store/ha34mixrwpd0k3mzzmmylhzrw7mwczgg-vm-test-run-forgejo-postgres
/nix/store/zjn3s1khg4109hv727pvqyqzwqipyi7p-vm-test-run-forgejo-sqlite3
/nix/store/i47kc54zr7s7ia6h6m5mw1ii1qqvyrbs-vm-test-run-forgejo-mysql
/nix/store/q1p6zyps93wz232msr32q7kfxgqd595s-vm-test-run-forgejo-postgres
/nix/store/3sk0id21y6h9cvy3dxsva88hknbpprc9-vm-test-run-forgejo-sqlite3
```
