From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.windows.mingw_w64_pthreads
Date: Fri, 06 Dec 2024 20:14:10 +0000
Message-ID: <362550.c2524078455@nixpkgs.nixlore.dev>
In-Reply-To: <362550@nixpkgs.nixlore.dev>
References: <362550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362550#issuecomment-2524078455
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A git bisect has tracked the failure down to this commit:
```
e05973a53bb83598a5f2c35f572e29e693451ccc is the first bad commit
commit e05973a53bb83598a5f2c35f572e29e693451ccc (HEAD)
Merge: fa87437fdb58 fb917de147f9
Author: John Ericson <git@JohnEricson.me>
Date:   Thu Nov 7 10:07:40 2024 -0500

    lib.systems.doubles: add aarch64-windows double (#335067)
```
