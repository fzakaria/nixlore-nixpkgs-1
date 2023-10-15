From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.18.6 -> 4.19.1, ldb: 2.7.2 -> 2.8.0
Date: Sun, 15 Oct 2023 13:57:17 +0000
Message-ID: <261079.c1763397124@nixpkgs.nixlore.dev>
In-Reply-To: <261079@nixpkgs.nixlore.dev>
References: <261079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261079#issuecomment-1763397124
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

samba 4.19.1 currently fails to build with
```
[...]
samba> Checking for python version >= 3.6.0                                                            : 3.10.12
samba> python headers                                                                                  : using cache
samba> Checking for system pyldb-util.cpython-310-x86_64-linux-gnu (>=2.8.0 <=2.8.999)                 : not found
samba> ERROR: Use of system library ldb depends on missing system library/libraries ['pyldb-util.cpython-310-x86_64-linux-gnu']
```
