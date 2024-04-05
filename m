From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ocamlPackages.eio_posix
Date: Fri, 05 Apr 2024 14:01:19 +0000
Message-ID: <301174.c2039888499@nixpkgs.nixlore.dev>
In-Reply-To: <301174@nixpkgs.nixlore.dev>
References: <301174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301174#issuecomment-2039888499
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can test later, but it looks like there is a workaround for this exact error at https://github.com/NixOS/nixpkgs/blob/15f378d47eed487f2ab11b03814ab7beecaee844/pkgs/tools/networking/nbd/default.nix#L51
