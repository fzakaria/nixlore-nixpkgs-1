From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atf
Date: Wed, 04 Jun 2025 13:51:23 +0000
Message-ID: <413910.c2940126540@nixpkgs.nixlore.dev>
In-Reply-To: <413910@nixpkgs.nixlore.dev>
References: <413910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413910#issuecomment-2940126540
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here the nix package I try to build: https://github.com/pimalaya/ortie/blob/master/package.nix

Looks like `atf` is built via `libiconv`. And yes it is a static build. Somehow it works as expected on darwin-x86_64.
