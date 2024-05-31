From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.lldb: add patch to remove origin variable
Date: Fri, 31 May 2024 03:16:58 +0000
Message-ID: <316045.c2141161622@nixpkgs.nixlore.dev>
In-Reply-To: <316045@nixpkgs.nixlore.dev>
References: <316045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316045#issuecomment-2141161622
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kgs/development/compilers/llvm/17/llvm/gnu-install-dirs.patch

yeah, that patch is wrong too -- in the llvm18 init it was fixed up a bit to remove $ORIGIN. IIRC
