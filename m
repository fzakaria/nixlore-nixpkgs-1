From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libclc: absorb into llvmPackages
Date: Sat, 28 Oct 2023 15:34:43 +0000
Message-ID: <263956.c1783850196@nixpkgs.nixlore.dev>
In-Reply-To: <263956@nixpkgs.nixlore.dev>
References: <263956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263956#issuecomment-1783850196
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I look right at the graphs, this reduces mesa's build-time dependencies from llvm 14, 15, 16 to just 16 🎉
