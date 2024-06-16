From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on LLVM stdenv
Date: Sun, 16 Jun 2024 16:36:20 +0000
Message-ID: <311930.c2171765163@nixpkgs.nixlore.dev>
In-Reply-To: <311930@nixpkgs.nixlore.dev>
References: <311930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311930#issuecomment-2171765163
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like enabling `llvm-libunwind` will fix it.
