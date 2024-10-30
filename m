From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] xar: cannot build on x86_64-linux
Date: Wed, 30 Oct 2024 20:32:09 +0000
Message-ID: <352453.c2448315283@nixpkgs.nixlore.dev>
In-Reply-To: <352453@nixpkgs.nixlore.dev>
References: <352453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352453#issuecomment-2448315283
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’d be good to coordinate that work in the Matrix macOS room. Linux‐to‐Darwin cross has been discussed before, but there are a bunch of issues we need to avoid. For instance, `cctools-port` is frequently behind, so we would likely want to extend our current `cctools`/`ld64` portability patches instead.

I believe our SDK derivation should basically just work as long as the relevant tools do. `stdenv` will need work (AIUI).
