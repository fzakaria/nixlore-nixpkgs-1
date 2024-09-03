From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with `buildGo123Module`
Date: Tue, 03 Sep 2024 07:09:05 +0000
Message-ID: <339057.rc1741540131@nixpkgs.nixlore.dev>
In-Reply-To: <339057.rc1741488236@nixpkgs.nixlore.dev>
References: <339057@nixpkgs.nixlore.dev> <339057.rc1741488236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339057#discussion_r1741540131
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:

I think `gopls` is another one that wants latest available Go as much as possible.
