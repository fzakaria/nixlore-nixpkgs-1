From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-lint: init at 0.3.0
Date: Wed, 25 Jun 2025 10:51:18 +0000
Message-ID: <419837.rc2166420557@nixpkgs.nixlore.dev>
In-Reply-To: <419837.patch.097ccc54f01e@nixpkgs.nixlore.dev>
References: <419837@nixpkgs.nixlore.dev> <419837.patch.097ccc54f01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419837#discussion_r2166420557
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-lint/package.nix b/pkgs/by-name/pr/protoc-gen-lint/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "protoc-gen-lint";
> +  version = "0.3.0";

Since this release is quite old I'd be tempted to use the latest commit

https://github.com/ckaznocha/protoc-gen-lint/compare/v0.3.0...master

But also there's no obvious worries like `x/net` so may not be worth it
