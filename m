From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby-lsp: fails to run on x86_64-linux
Date: Sun, 23 Mar 2025 14:11:03 +0000
Message-ID: <386606.c2746238275@nixpkgs.nixlore.dev>
In-Reply-To: <386606@nixpkgs.nixlore.dev>
References: <386606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386606#issuecomment-2746238275
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related with the update of prism in https://github.com/NixOS/nixpkgs/pull/370214 but current ruby-lsp only works with 'prism' (>= 0.22.0, < 0.25); we should maybe update all the things in `pkgs/top-level/ruby-packages.nix` to avoid those kind of issues?

Fix https://github.com/NixOS/nixpkgs/pull/392396
