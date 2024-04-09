From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cling: cleanup, fix runtime error
Date: Tue, 09 Apr 2024 09:16:56 +0000
Message-ID: <302749.c2044529455@nixpkgs.nixlore.dev>
In-Reply-To: <302749@nixpkgs.nixlore.dev>
References: <302749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302749#issuecomment-2044529455
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran the above on aarch64-darwin:
```
$ result/bin/cling

****************** CLING ******************
* Type C++ code and press enter to run it *
*             Type .q to exit             *
*******************************************
[cling]$ #include <iostream>
[cling]$ std::cout << "hi" << std::endl;
hi
[cling]$ .q
```
