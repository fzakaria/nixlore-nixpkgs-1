From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lerc: expose available pkg-config modules via meta
Date: Thu, 18 Jul 2024 14:15:32 +0000
Message-ID: <327213.c2236650645@nixpkgs.nixlore.dev>
In-Reply-To: <327213@nixpkgs.nixlore.dev>
References: <327213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327213#issuecomment-2236650645
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 327213` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- haskellPackages.gi-adwaita
- haskellPackages.gi-adwaita.doc
- haskellPackages.gi-gtk_4 (haskellPackages.gi-gtk_4_0_9)
- haskellPackages.gi-gtk_4.doc (haskellPackages.gi-gtk_4_0_9.doc)

  19 packages built:

- haskellPackages.ghcjs-dom-hello
- haskellPackages.ghcjs-dom-hello.data
- haskellPackages.ghcjs-dom-hello.doc
- haskellPackages.gi-gdk_4 (haskellPackages.gi-gdk_4_0_8)
- haskellPackages.gi-gdk_4.doc (haskellPackages.gi-gdk_4_0_8.doc)
- haskellPackages.gi-gsk
- haskellPackages.gi-gsk.doc
- haskellPackages.gi-javascriptcore
- haskellPackages.gi-javascriptcore.doc
- haskellPackages.gi-webkit2
- haskellPackages.gi-webkit2.doc
- haskellPackages.jsaddle-hello
- haskellPackages.jsaddle-hello.doc
- haskellPackages.jsaddle-webkit2gtk
- haskellPackages.jsaddle-webkit2gtk.doc
- haskellPackages.reflex-dom
- haskellPackages.reflex-dom.doc
- haskellPackages.webkit2gtk3-javascriptcore
- haskellPackages.webkit2gtk3-javascriptcore.doc
