From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14.1.0 -> 14.2.0
Date: Sun, 18 Aug 2024 20:38:23 +0000
Message-ID: <331603.c2295383316@nixpkgs.nixlore.dev>
In-Reply-To: <331603@nixpkgs.nixlore.dev>
References: <331603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331603#issuecomment-2295383316
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the aarch64-darwin build issue on the nix-commuity darwin builder, the fault is in https://github.com/trofi/nixpkgs/blob/9b6543bd8082f76c75873fe5f5f2284d0eef1efb/pkgs/development/compilers/gcc/patches/default.nix#L149
