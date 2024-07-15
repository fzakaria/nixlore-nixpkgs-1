From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua dependencies not seen for vim plugins built with buildNeovimPlugin
Date: Mon, 15 Jul 2024 17:41:11 +0000
Message-ID: <318925.c2229049034@nixpkgs.nixlore.dev>
In-Reply-To: <318925@nixpkgs.nixlore.dev>
References: <318925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318925#issuecomment-2229049034
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for now it just wraps lua libraries
https://github.com/NixOS/nixpkgs/blob/56d6da9252d433938ad9ae53b7c50f8bab10482e/pkgs/applications/editors/neovim/wrapper.nix#L174
but one could wrap executables, python dependencies etc. Just a matter of reading the propagated-build-inputs file in finalPackdir and select what we want to wrap.
