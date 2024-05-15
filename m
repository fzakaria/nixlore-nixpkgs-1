From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build
Date: Wed, 15 May 2024 11:43:00 +0000
Message-ID: <311819.c2112306996@nixpkgs.nixlore.dev>
In-Reply-To: <311819@nixpkgs.nixlore.dev>
References: <311819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311819#issuecomment-2112306996
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where exactly was the build failure? I can't reproduce locally on `master` ([8dee8bf](https://github.com/NixOS/nixpkgs/commit/8dee8bf3fd491cca2e6b541e17cd8bed4894dda6)) nor on `staging` with `nix build --impure --rebuild --expr 'with (import ./. {}); wayland.override { withDocumentation = true; }'`, it builds just fine on `x86_64-linux`

https://hydra.nixos.org/build/259520239
