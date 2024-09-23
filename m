From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Mon, 23 Sep 2024 19:48:36 +0000
Message-ID: <330048.c2369228995@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#issuecomment-2369228995
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe our linker wrapper needs to be smarted about when it sets --dynamic-linker? Hopefully there's _something_ in the flags that would indicate this isn't the sort of thing that should have a dynamic linker set?

Probably, we should check for something which indicates a freestanding or freestanding like environment. `NIX_LOG` will probably help here.
