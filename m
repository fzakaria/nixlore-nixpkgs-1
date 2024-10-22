From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: prevent propagating inputs
Date: Tue, 22 Oct 2024 21:12:15 +0000
Message-ID: <300186.c2430305774@nixpkgs.nixlore.dev>
In-Reply-To: <300186@nixpkgs.nixlore.dev>
References: <300186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300186#issuecomment-2430305774
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git show
commit 1f9d2cf67508efd9b5e81cdf7af556bbbfe02377 (HEAD -> master, origin/master, origin/HEAD)
 nix-shell -I nixpkgs=. -p awscli2

[nix-shell:~/nixpkgs]$ echo $PYTHONPATH
/nix/store/hn4d719zgsaq2hhwwcy1q8fc43idcyq.....
[TRUNCATED]

exit # exit previous shell

git checkout a44b0f635ebe4eeaee497edcad816ae5eb432710
HEAD is now at a44b0f635ebe awscli2: prevent propagating inputs

[kirillvr@tsutenkaku:~/nixpkgs]$ nix-shell -I nixpkgs=. -p awscli2
[nix-shell:~/nixpkgs]$ echo $PYTHONPATH
```
