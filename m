From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jedi: 0.19.0 -> 0.19.1
Date: Mon, 23 Oct 2023 21:54:13 +0000
Message-ID: <262910.c1776082275@nixpkgs.nixlore.dev>
In-Reply-To: <262910@nixpkgs.nixlore.dev>
References: <262910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262910#issuecomment-1776082275
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, thanks GitHub. This is clearly based on staging. What's wrong with you?
```
commit 29009b9dffa26fc0add86e537f734c275ffba30b (HEAD -> jedi-0.19.1, mweinelt/jedi-0.19.1)
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Mon Oct 23 13:12:08 2023 +0200

    python311Packages.jedi: 0.19.0 -> 0.19.1
    
    https://github.com/davidhalter/jedi/blob/v0.19.1/CHANGELOG.rst#0191-2023-10-02
    
    Drops django from test inputs, since it causes an infinite recursion.

commit 25920d8de2f828907aa4059e9330a1edfecceeb8 (origin/staging)
Merge: 2c2c0379b759 4c6fd59fcd6a
Author: Robert Scott <code@humanleg.org.uk>
Date:   Mon Oct 23 19:23:02 2023 +0100

    Merge pull request #253194 from risicle/ris-nix-hardening-enable-fortify3-imply-fortify
    
    cc-wrapper: ensure `NIX_HARDENING_ENABLE` `fortify3` implies `fortify` too
```
