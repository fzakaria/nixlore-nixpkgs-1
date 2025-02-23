From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: init at 0.3.2
Date: Sun, 23 Feb 2025 22:07:26 +0000
Message-ID: <383536.rc1966903885@nixpkgs.nixlore.dev>
In-Reply-To: <383536.patch.ee7fd661e8f8@nixpkgs.nixlore.dev>
References: <383536@nixpkgs.nixlore.dev> <383536.patch.ee7fd661e8f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383536#discussion_r1966903885
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasm-language-tools/package.nix b/pkgs/by-name/wa/wasm-language-tools/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Consider using `finalAttrs`
