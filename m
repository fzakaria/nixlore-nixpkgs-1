From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts.ro-ro: init at 3.3.10
Date: Wed, 05 Jun 2024 21:57:45 +0000
Message-ID: <313374.c2151027473@nixpkgs.nixlore.dev>
In-Reply-To: <313374@nixpkgs.nixlore.dev>
References: <313374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313374#issuecomment-2151027473
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase (squash) those following commits into one commit:
- hunspellDicts.ro-ro: init at 3.3.10 (pick)
- hunspellDicts.ro-ro: fixed license (squash)
- hunspellDicts.ro-ro: using the hash attribute (squash) 
- hunspellDicts.ro-ro: fixed SRI hash (squash)
Nixpkgs uses atomic commits for ease of troubleshooting and using old packages.

And for merge conflict, don't merge master to branch, use rebase instead. (copied from another PR):
```
git checkout master
git reset --hard
git pull
git checkout hunspell-ro_RO
git rebase master
fix the conflict(s)
git push --force-with-lease
```
