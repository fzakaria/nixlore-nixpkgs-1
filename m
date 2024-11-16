From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] forgejo: 7.0.10 -> 7.0.11
Date: Sat, 16 Nov 2024 19:11:27 +0000
Message-ID: <356533.c2480742182@nixpkgs.nixlore.dev>
In-Reply-To: <356533@nixpkgs.nixlore.dev>
References: <356533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356533#issuecomment-2480742182
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vm tests pass
```
nix-build -A forgejo.tests
/nix/store/rqnaxlnzyb8pyffhv3qidgwjz92jrp2i-vm-test-run-forgejo-mysql
/nix/store/9rmc0bf3sy8r78ll55brymzsxb62rrpb-vm-test-run-forgejo-postgres
/nix/store/3kijxxqqaa7ilba0mx8hvb14gdhlj46y-vm-test-run-forgejo-sqlite3
```
