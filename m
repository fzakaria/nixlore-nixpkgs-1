From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Mon, 14 Apr 2025 07:19:48 +0000
Message-ID: <398486.c2800702982@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2800702982
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing PHP from `github:nixos/nixpkgs/nixpkgs-unstable` and `github:nixos/nixpkgs/nixpkgs-24.11-darwin` is also failing.
Building PHP from source following the steps using https://github.com/php/php-src (but using nix for packages) also fails with the same error.
