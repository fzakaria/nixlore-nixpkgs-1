From: "MarcCoquand" <MarcCoquand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libargon2 does not properly update LD_LIBRARY_PATH (Fatal error: exception Dl.DL_error("libargon2.so.1: cannot open shared object file: No such file or directory"))
Date: Tue, 09 Jan 2024 18:19:05 +0000
Message-ID: <277559.c1883559710@nixpkgs.nixlore.dev>
In-Reply-To: <277559@nixpkgs.nixlore.dev>
References: <277559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277559#issuecomment-1883559710
X-GitHub-Login: MarcCoquand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by a downstream issue, where the library I use does not correctly reference libargon2 (https://github.com/ocaml/opam-repository/pull/24314). As such I am closing this.
