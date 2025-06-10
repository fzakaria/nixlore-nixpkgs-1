From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Tue, 10 Jun 2025 17:54:22 +0000
Message-ID: <415275.rc2138480561@nixpkgs.nixlore.dev>
In-Reply-To: <415275.rc2138247503@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev> <415275.rc2138247503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#discussion_r2138480561
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfx/package.nix b/pkgs/by-name/df/dfx/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cmake,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "dfx";
> +  version = "0.27.0";
> +
> +  src = fetchFromGitHub {

hmm haven't looked into that yet
