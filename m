From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnat fails to build on aarch64-linux
Date: Sun, 10 Nov 2024 22:20:36 +0000
Message-ID: <354837.c2466959030@nixpkgs.nixlore.dev>
In-Reply-To: <354837@nixpkgs.nixlore.dev>
References: <354837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354837#issuecomment-2466959030
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like gnat-bootstrap actually [does use those builds](https://github.com/NixOS/nixpkgs/blob/1593115346ba043ff621ee5e88e95c083d9023b8/pkgs/development/compilers/gnat-bootstrap/default.nix#L11). If bootstrapping is most of the issue, @ethindp, would aarch64 support be simple to add in? Thanks again :)
