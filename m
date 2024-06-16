From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add libedit
Date: Sun, 16 Jun 2024 13:10:30 +0000
Message-ID: <300157.r2121427535@nixpkgs.nixlore.dev>
In-Reply-To: <300157@nixpkgs.nixlore.dev>
References: <300157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300157#pullrequestreview-2121427535
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Please can you add libedit to the args of the root llvm default.nix as well:~

https://github.com/NixOS/nixpkgs/blob/ba06293cdba1c94af9710024abf3b94cf8d76349/pkgs/development/compilers/llvm/git/default.nix#L1-L3

~This will allow creating a consistent set of llvmPackages where libedit is overridden by doing `llvmPackages.override`, which is otherwise hard to achieve by doing `llvmPackages.llvm.override` since it is difficult to thread the overridden llvm through.~

~Edit, see also: https://github.com/NixOS/nixpkgs/pull/320261/files~

The PR took an approach which means it's not necessary any more, carry on. (Though the comment below is still relevant)
