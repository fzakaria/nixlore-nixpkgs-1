From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Mon, 01 Jul 2024 18:52:42 +0000
Message-ID: <318674.c2200806414@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2200806414
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feels like this issue is becoming a general "make it easy/possible to re-wrap a compiler for a different target" point of reference.

Incidentally @K900 how does the ffmpeg situation react to being given an un-wrapped `clang` for `cuda-llvm` mode?
