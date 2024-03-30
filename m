From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning from clang when using ocaml
Date: Sat, 30 Mar 2024 18:05:15 +0000
Message-ID: <299972.c2028398400@nixpkgs.nixlore.dev>
In-Reply-To: <299972@nixpkgs.nixlore.dev>
References: <299972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299972#issuecomment-2028398400
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

umm ok . I have clang in my configuration, added it so opam can build the compiler.

is it possible to change this behavior or is it better to do without opam ? I realize ocaml compiler is managed by opam, indeed. So maybe I could use ocaml from nix packages and don't use opam at all using only packages from nix and use nix-shell for specific purpose environment. I am not sure about the behavior of dune in this case. 

what do you think about this?
