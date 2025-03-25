From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 10.0.2 -> 10.0.3
Date: Tue, 25 Mar 2025 18:00:27 +0000
Message-ID: <393054.r2714704196@nixpkgs.nixlore.dev>
In-Reply-To: <393054@nixpkgs.nixlore.dev>
References: <393054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393054#pullrequestreview-2714704196
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
# nix-build -A forgejo.tests --system x86_64-linux
/nix/store/zh466386b4h3s6wy6ivfa6h33ncc0wfm-vm-test-run-forgejo-mysql
/nix/store/y5j7c2vv0ap7qdk33r1rnvgnpib2x22d-vm-test-run-forgejo-postgres
/nix/store/ircyyrs5p4dr5qa818qsxb04g0020sjh-vm-test-run-forgejo-sqlite3

# nix-build -A forgejo.tests --system aarch64-linux
/nix/store/i8nma51291538s7xpvpcri64fl3spvqs-vm-test-run-forgejo-mysql
/nix/store/wzkihd51lkhskv4k756a50ir5cbp16c2-vm-test-run-forgejo-postgres
/nix/store/kk2djxl0s3j3iaasj4ncbcsmjq61nlpm-vm-test-run-forgejo-sqlite3
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
