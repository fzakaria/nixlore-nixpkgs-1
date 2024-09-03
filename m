From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with `buildGo123Module`
Date: Tue, 03 Sep 2024 06:20:06 +0000
Message-ID: <339057.rc1741488236@nixpkgs.nixlore.dev>
In-Reply-To: <339057.patch.2bd2d99287d2@nixpkgs.nixlore.dev>
References: <339057@nixpkgs.nixlore.dev> <339057.patch.2bd2d99287d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339057#discussion_r1741488236
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:

Are there any other projects that are affected by this in the same way?
A buildGoModule_latest would be useful in that instance.
