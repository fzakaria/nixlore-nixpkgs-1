From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 20:42:46 +0000
Message-ID: <307880.c2218696377@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#issuecomment-2218696377
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Pinging you on the Haskell changes in https://github.com/NixOS/nixpkgs/pull/307880/commits/bc1e05e3290de828b437f3a94d4911aaa7b7c94c.

The gist of the change is the updated ld64 signs binaries and flags them as linker-signed, which cctools and LLVM recognize. Running `strip` and `install_name_tool` on a linker-signed binary will update ad hoc signatures automatically.
