From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] forgejo: 9.0.1 -> 9.0.2, forgejo-lts: 7.0.10 -> 7.0.11
Date: Sat, 16 Nov 2024 13:00:43 +0000
Message-ID: <356354.r2440362684@nixpkgs.nixlore.dev>
In-Reply-To: <356354@nixpkgs.nixlore.dev>
References: <356354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356354#pullrequestreview-2440362684
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

vm tests pass on x86_64-linux
```
nix-build -A forgejo.tests -A forgejo-lts.tests
/nix/store/n7ldaspsjyz1bj9sps3zz0lz20s97xkg-vm-test-run-forgejo-mysql
/nix/store/9s3i7s3flsim2390anfp27ryh8z59z4y-vm-test-run-forgejo-postgres
/nix/store/863x53jcinn7wvg6hn1dxw545yqnxxhc-vm-test-run-forgejo-sqlite3
/nix/store/w112f0n8mjc9kfamyx0ird865p3b9rvj-vm-test-run-forgejo-mysql
/nix/store/xqiiphzp3k7ms75c36n88f45szz6gqj9-vm-test-run-forgejo-postgres
/nix/store/m90n33fzy9mqpa7c5hzmxm3zmxmhsh0k-vm-test-run-forgejo-sqlite3
```

Reviewed-by: NyCodeGHG <NyCodeGHG@users.noreply.github.com>
