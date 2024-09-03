From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with `buildGo123Module`
Date: Tue, 03 Sep 2024 08:33:49 +0000
Message-ID: <339057.rc1741657450@nixpkgs.nixlore.dev>
In-Reply-To: <339057.rc1741488236@nixpkgs.nixlore.dev>
References: <339057@nixpkgs.nixlore.dev> <339057.rc1741488236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339057#discussion_r1741657450
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:

Ah okay, I don't really understand how things work in nixpkgs tbh so you might have the better answer than me. For now the most important thing for me is `golangci-lint` and `gopls` because it has a really nasty habit of freezing my system with all RAM and CPU maxed out whenever I open my LSP enabled Neovim on a project with latest go.mod file so I think these two should always use latest available Go version when possible.
