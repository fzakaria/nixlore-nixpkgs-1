From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parinfer-rust-emacs: init at 0.4.6
Date: Sun, 09 Jun 2024 01:08:22 +0000
Message-ID: <310468.c2156253452@nixpkgs.nixlore.dev>
In-Reply-To: <310468@nixpkgs.nixlore.dev>
References: <310468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310468#issuecomment-2156253452
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work @brsvh, I'm happy to see this package exists now. One thing I may add is on Darwin, `emacsPackages.parinfer-rust-mode` expects the library file to have the extension `.so`, but the rust toolchain compiles dynamic libraries with the extension `.dylib`. Since this package was made solely to be used with `parinfer-rust-mode`, it would make sense to change the extension for Darwin, or at the very least provide both a `.dylib` and a `.so` file.
