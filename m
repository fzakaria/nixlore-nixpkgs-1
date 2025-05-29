From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbook: 0.4.0 -> 0.5.0
Date: Thu, 29 May 2025 07:43:22 +0000
Message-ID: <409089.c2918594267@nixpkgs.nixlore.dev>
In-Reply-To: <409089@nixpkgs.nixlore.dev>
References: <409089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409089#issuecomment-2918594267
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something has changed in the meantime.  If I merged this, I'd get
```
[...]
go: downloading rsc.io/tmplfunc v0.0.3
# github.com/linxGnu/grocksdb
../go/pkg/mod/github.com/linx!gnu/grocksdb@v1.9.8/db.go:1685:2: could not determine what C.rocksdb_delete_file refers to
```
That's x86_64-linux, /nix/store/wx493bbc1p7bajm4x0gcs50nl42nhn8d-blockbook-0.5.0.drv
