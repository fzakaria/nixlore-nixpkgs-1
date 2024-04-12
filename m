From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common libunwind
Date: Fri, 12 Apr 2024 18:33:58 +0000
Message-ID: <303447.c2052268509@nixpkgs.nixlore.dev>
In-Reply-To: <303447@nixpkgs.nixlore.dev>
References: <303447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303447#issuecomment-2052268509
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is it `(hasPatches || lib.versionOlder release_version "18")` and not just `hasPatches`? I don't see what is special about LLVM 18 still.
