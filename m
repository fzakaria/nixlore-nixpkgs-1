From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 9.0.0 -> 9.0.1, forgejo-lts: 7.0.9 -> 7.0.10
Date: Mon, 28 Oct 2024 17:55:00 +0000
Message-ID: <351929.r2399808390@nixpkgs.nixlore.dev>
In-Reply-To: <351929@nixpkgs.nixlore.dev>
References: <351929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351929#pullrequestreview-2399808390
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

upstream diffs lgtm and our VM tests pass on `x86_64-linux`:

```bash
# nix-build -A forgejo.tests -A forgejo-lts.tests
/nix/store/lgvsbczddrajfa80zxhf6pk624d71x1h-vm-test-run-forgejo-mysql
/nix/store/v7fdr73x7f4cy0w14vd0l5p4ybzdk32j-vm-test-run-forgejo-postgres
/nix/store/1apzpr93x8wlaynqsax5knsxqgv6ib6m-vm-test-run-forgejo-sqlite3
/nix/store/dp2h5q71iwazjkx72ccds000qxjg2lz0-vm-test-run-forgejo-mysql
/nix/store/y954y4n9pydmgysjayrzyi4w4h11sab9-vm-test-run-forgejo-postgres
/nix/store/r90p9izhvaj4abihskz6hwnwg9f0d496-vm-test-run-forgejo-sqlite3
```

thanks :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
