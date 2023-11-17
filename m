From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python/hooks: restore catchConflictHook for python<3.10
Date: Fri, 17 Nov 2023 17:23:08 +0000
Message-ID: <267669.c1816810394@nixpkgs.nixlore.dev>
In-Reply-To: <267669@nixpkgs.nixlore.dev>
References: <267669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267669#issuecomment-1816810394
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub doing eventually consistent things again....
```
commit 82d5b907913bffe07b196ece903836cc133b4025 (HEAD -> catch-python2-conflicts, mweinelt/catch-python2-conflicts)
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Wed Nov 15 14:44:01 2023 +0100

    python/hooks: restore catchConflictHook for python<3.10
    
    By restoring and diverting to the old version.
    
    Previously the newer language features and use of more modern stdlib
    imports broke the hook on Python<3.10.

commit 389af8de568ec99853eb6a171bd2a62f0313b45c (origin/staging)
Merge: 991a07725b42 e9ca6038eb5f
Author: Robin Gloster <mail@glob.in>
Date:   Fri Nov 17 16:24:21 2023 +0100

    Merge pull request #268075 from alyssais/rust-1.74.0
    
    rustc,cargo: 1.73.0 -> 1.74.0
```
