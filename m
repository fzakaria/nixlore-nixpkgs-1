From: "jimmidyson" <jimmidyson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: build with `buildGo123Module`
Date: Tue, 03 Sep 2024 16:31:20 +0000
Message-ID: <339057.rc1742358755@nixpkgs.nixlore.dev>
In-Reply-To: <339057.rc1741488236@nixpkgs.nixlore.dev>
References: <339057@nixpkgs.nixlore.dev> <339057.rc1741488236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339057#discussion_r1742358755
X-GitHub-Login: jimmidyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -1,6 +1,6 @@
> -{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:

govulncheck too 🙏
