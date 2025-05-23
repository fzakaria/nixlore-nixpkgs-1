From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kaldi
Date: Fri, 23 May 2025 12:16:18 +0000
Message-ID: <410123.c2904232985@nixpkgs.nixlore.dev>
In-Reply-To: <410123@nixpkgs.nixlore.dev>
References: <410123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410123#issuecomment-2904232985
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to
```
fc9c33366b98237cc759cdd90ef6058f5a1cb9dd is the first bad commit
commit fc9c33366b98237cc759cdd90ef6058f5a1cb9dd
Merge: 585f76290ed6 58af658f998b
Author: Vladimír Čunát <v@cunat.cz>
Date:   Mon Dec 23 14:57:53 2024 +0100

    staging-next 2024-12-04 (#361878)
```
