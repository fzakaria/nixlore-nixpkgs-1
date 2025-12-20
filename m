From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Sat, 20 Dec 2025 13:23:34 +0000
Message-ID: <411517.rc2637114401@nixpkgs.nixlore.dev>
In-Reply-To: <411517.patch.c57c4da9a17d@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev> <411517.patch.c57c4da9a17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#discussion_r2637114401
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix

`cohttp-async` at version 6.2 won’t build with OCaml < 5.1.
