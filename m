From: "jimmidyson" <jimmidyson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with `buildGo123Module`
Date: Sun, 08 Sep 2024 13:58:31 +0000
Message-ID: <339057.rc1749243267@nixpkgs.nixlore.dev>
In-Reply-To: <339057.rc1743401346@nixpkgs.nixlore.dev>
References: <339057@nixpkgs.nixlore.dev> <339057.rc1743401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339057#discussion_r1749243267
X-GitHub-Login: jimmidyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:

Seems to be lots of different ways to achieve this! I want to submit a pr to do the same for [govulncheck](https://github.com/NixOS/nixpkgs/blob/5c5ec7c007298507c232e66ad45056aa7a518365/pkgs/tools/security/govulncheck/default.nix#L8) to build it with latest go for the same reason as this pr, but I'm not sure which option to choose.
