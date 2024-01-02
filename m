From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap go from source
Date: Tue, 02 Jan 2024 13:47:03 +0000
Message-ID: <277244.c1874046680@nixpkgs.nixlore.dev>
In-Reply-To: <277244@nixpkgs.nixlore.dev>
References: <277244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277244#issuecomment-1874046680
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gccgo is already used to bootstrap some target. You just need to this line to bootstrap more target.

https://github.com/NixOS/nixpkgs/blob/4de6500caffe0c0e6a113b82f3382a6e58a4a515/pkgs/development/compilers/go/1.21.nix#L20
