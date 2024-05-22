From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Wed, 22 May 2024 14:59:00 +0000
Message-ID: <313539.c2125020001@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#issuecomment-2125020001
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried getting ofborg to build bash for Apple Silicon M1 Linux but it seems that bash didn't like the compiler:
```
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether the C compiler works... no
configure: error: in `/build/bash-5.2':
configure: error: C compiler cannot create executables
See `config.log' for more details
```
