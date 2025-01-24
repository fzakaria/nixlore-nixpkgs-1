From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.clang: remove -nostdlibinc flag
Date: Fri, 24 Jan 2025 18:59:44 +0000
Message-ID: <370180.c2613193326@nixpkgs.nixlore.dev>
In-Reply-To: <370180@nixpkgs.nixlore.dev>
References: <370180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370180#issuecomment-2613193326
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you talking about #375745? It shouldn't depend on kernel version. 

Edit: Merged the workaround (#375850), thanks for the ping.
