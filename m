From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] llvmPackages_{[12, 17] + git}.libcxx: re-export libcxxabi new, delete, exceptions
Date: Tue, 23 Jan 2024 06:27:42 +0000
Message-ID: <282624.c1905369444@nixpkgs.nixlore.dev>
In-Reply-To: <282624@nixpkgs.nixlore.dev>
References: <282624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282624#issuecomment-1905369444
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am likely going to implement this change differently -- eg: build libcxx and libcxxabi together -- but since the changes to llvm 12-17 + git are tested and verified to work (simple smoke test of compiling + linking a hello-world.cxx for all except for llvm 16 which was tested more thoroughly by @reckenrode) i figure they can be posted.
