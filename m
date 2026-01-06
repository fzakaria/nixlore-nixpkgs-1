From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Tue, 06 Jan 2026 21:08:22 +0000
Message-ID: <424753.r3632522249@nixpkgs.nixlore.dev>
In-Reply-To: <424753@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#pullrequestreview-3632522249
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix-build -A nixosTests.openafs
[snip]
/nix/store/jp006crzbw0anylb7vgaf5qc88ri04fi-vm-test-run-openafs
```

My only comment here is that probably `nixosTests.openafs` should be exposed under openafs's passthru.tests attribute, but given this has been waiting long enough I'll merge it.

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
