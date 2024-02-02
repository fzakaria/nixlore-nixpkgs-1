From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Fri, 02 Feb 2024 18:00:18 +0000
Message-ID: <271496.rc1476487890@nixpkgs.nixlore.dev>
In-Reply-To: <271496.rc1474935463@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.rc1474935463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1476487890
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +, rustPlatform
> +, stdenv
> +, stdenvNoCC
> +, wasm-bindgen-cli
> +, webkitgtk
> +}:
> +
> +stdenv.mkDerivation rec {

I changed it as shown in the example. Please let me know if it is correct like that. For `ESBUILD_BINARY_PATH`, I just used a `let` expression. Could this be enhanced?
