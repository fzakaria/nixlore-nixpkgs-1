From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: tcmalloc issue in older native source games
Date: Thu, 28 Mar 2024 09:16:22 +0000
Message-ID: <292139.c2024734832@nixpkgs.nixlore.dev>
In-Reply-To: <292139@nixpkgs.nixlore.dev>
References: <292139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292139#issuecomment-2024734832
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where is that library located?

`$TF2_FOLDER/bin/libtcmalloc_minimal.so.4`

> Is TF2 an x86-32 binary, not x86-64?

TF2 is 32-bit only, unless you opt in to [the x64_test beta branch](https://steamdb.info/app/440/depots/?branch=x64_test).
