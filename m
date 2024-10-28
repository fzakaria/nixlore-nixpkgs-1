From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang: Drop CLANG_DEFAULT_CXX_STDLIB
Date: Mon, 28 Oct 2024 02:07:46 +0000
Message-ID: <351685.c2440364565@nixpkgs.nixlore.dev>
In-Reply-To: <351685@nixpkgs.nixlore.dev>
References: <351685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351685#issuecomment-2440364565
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To note, the flag was misinterpreted in its use. [Source](https://github.com/llvm/llvm-project/blob/5287a9b3456fe7aefa24c8da95ef265b8dba875b/clang/CMakeLists.txt#L233)
