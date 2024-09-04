From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with `buildGo123Module`
Date: Wed, 04 Sep 2024 10:11:30 +0000
Message-ID: <339057.rc1743454804@nixpkgs.nixlore.dev>
In-Reply-To: <339057.rc1743401346@nixpkgs.nixlore.dev>
References: <339057@nixpkgs.nixlore.dev> <339057.rc1743401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339057#discussion_r1743454804
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:

Having `buildGoModule_latest` or some sort like suggested by @Mic92 is the way to go IMO.
