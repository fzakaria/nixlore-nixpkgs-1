From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Thu, 15 Aug 2024 08:37:09 +0000
Message-ID: <334730.c2290895407@nixpkgs.nixlore.dev>
In-Reply-To: <334730@nixpkgs.nixlore.dev>
References: <334730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334730#issuecomment-2290895407
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
3a6026ad2368c9f214eae6856c0eb7fb013e1577 is the first bad commit
commit 3a6026ad2368c9f214eae6856c0eb7fb013e1577 (HEAD)
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Sun Jul 21 16:15:57 2024 +0200

    python312Packages.cryptography: 42.0.8 -> 43.0.0
    
    https://cryptography.io/en/latest/changelog/#v43-0-0

 pkgs/development/python-modules/cryptography/default.nix | 37 ++++++++++++++++---------------------
 pkgs/development/python-modules/cryptography/vectors.nix |  2 +-
 2 files changed, 17 insertions(+), 22 deletions(-)
```
#328927

cc @mweinelt
