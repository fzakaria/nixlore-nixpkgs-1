From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HUGE output size of `python311Packages.jupyter-server` on Darwin
Date: Wed, 27 Mar 2024 11:44:06 +0000
Message-ID: <299427.c2022570481@nixpkgs.nixlore.dev>
In-Reply-To: <299427@nixpkgs.nixlore.dev>
References: <299427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299427#issuecomment-2022570481
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like both favicons are the same file with lots of null lines.
```
00000000  00 00 01 00 04 00 10 10  3c 00 30 30 00 00 00 00  |........<.00....|
00000010  00 00 46 00 00 00 00 00  00 00 00 00 20 00 a8 10  |..F......... ...|
00000020  00 00 ae 04 00 00 30 30  3c 00 00 00 00 00 00 00  |......00<.......|
00000030  00 00 56 15 00 00 40 40  00 00 00 00 00 00 00 00  |..V...@@........|
00000040  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
30300030  00 00 00 00 00 00 00 00  00 00 00 00 04 00 00 00  |................|
30300040
```
