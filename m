From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-lint: init at 0.3.0
Date: Wed, 25 Jun 2025 11:35:15 +0000
Message-ID: <419837.rc2166497283@nixpkgs.nixlore.dev>
In-Reply-To: <419837.rc2166420557@nixpkgs.nixlore.dev>
References: <419837@nixpkgs.nixlore.dev> <419837.rc2166420557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419837#discussion_r2166497283
X-GitHub-Login: jherland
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

Understood. Thanks for the heads up.
