From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libuv (riscv64)
Date: Sat, 15 Jun 2024 13:01:57 +0000
Message-ID: <304666.c2169546386@nixpkgs.nixlore.dev>
In-Reply-To: <304666@nixpkgs.nixlore.dev>
References: <304666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304666#issuecomment-2169546386
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is related, but I'm getting the same failure when compiling on a native x86-64 7950X3D with `nixpkgs.localSystem.gcc.arch = "znver4"`. Build log [here](https://gist.github.com/romner-set/b07aadd358efe57e552d075f4ec521ac), latest 24.05.
