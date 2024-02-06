From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: fix `clang-16` build
Date: Tue, 06 Feb 2024 20:39:58 +0000
Message-ID: <286469.r1866276165@nixpkgs.nixlore.dev>
In-Reply-To: <286469@nixpkgs.nixlore.dev>
References: <286469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286469#pullrequestreview-1866276165
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix build --impure --expr 'with import ./. {}; (procmail.overrideAttrs (oA: {stdenv = clangStdenv;}))'` builds for me

Reviewed-by: siraben <siraben@users.noreply.github.com>
