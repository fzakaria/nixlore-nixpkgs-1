From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils 2.41 -> 2.42
Date: Thu, 16 May 2024 21:24:56 +0000
Message-ID: <304035.c2116216054@nixpkgs.nixlore.dev>
In-Reply-To: <304035@nixpkgs.nixlore.dev>
References: <304035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304035#issuecomment-2116216054
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/NixOS/nixpkgs/pull/283732#issuecomment-1920973878 `nixpkgs` still needs at least two prerequisites:
- [x] `valgrind` [fix](https://sourceware.org/git/?p=valgrind.git;a=commitdiff;h=d35005cef8ad8207542738812705ceabf137d7e0). Version update might do: https://github.com/NixOS/nixpkgs/pull/309109
- [x] `kexec-tools` upstream [fix](https://github.com/horms/kexec-tools/commit/328de8e00e298f00d7ba6b25dc3950147e9642e6) to pull into `nixpkgs`: https://github.com/NixOS/nixpkgs/pull/312313
