From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Mon, 29 Jul 2024 08:25:35 +0000
Message-ID: <329836.rc1694807681@nixpkgs.nixlore.dev>
In-Reply-To: <329836.rc1694786944@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev> <329836.rc1694786944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#discussion_r1694807681
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix

Try `cmakeFlags = [ "--trace-expand" ]` or `(lib.cmakeBool "CMAKE_VERBOSE_MAKEFILE" true)` to figure out at least which variable is being assigned the interpreter's path
