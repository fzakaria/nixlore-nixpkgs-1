From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Wed, 25 Dec 2024 11:15:51 +0000
Message-ID: <368091.c2561843607@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2561843607
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther postgresql_14 builds for me on master
```
commit 87060a022a39438d025221bb6848fa2e4ffb113d (HEAD -> master, origin/master, origin/HEAD)
Merge: 083902dc0105 a36a61d30840
Author: nixpkgs-merge-bot[bot] <148217876+nixpkgs-merge-bot[bot]@users.noreply.github.com>
Date:   Wed Dec 25 11:07:03 2024 +0000

    shopware-cli: 0.4.61 -> 0.4.62 (#367898)


[kirillvr@osaka:~/nixpkgs]$ nix-build -A postgresql_14
/nix/store/m9vb40xxr6gckjzpfxnqcmjqsks2gx03-postgresql-14.15
```
can you provide more info ? perhaps create an issue ?
