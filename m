From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig-0.12.0
Date: Tue, 04 Jun 2024 12:18:56 +0000
Message-ID: <317055.c2147394795@nixpkgs.nixlore.dev>
In-Reply-To: <317055@nixpkgs.nixlore.dev>
References: <317055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317055#issuecomment-2147394795
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Zig make use of Clang on Linux too? Because this might still be possible to trouble shoot with clangStdenv or such on Linux.

Let's ping the @NixOS/llvm team because I'm not familiar with how Clang is supposed to pick up the included headers.

EDIT; Is the problem simply that the wrapper puts those headers under `<clang-wrapper>/resource-root/include` and therefore they aren't next to the actual clang binary?
