From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keym: init at unstable-2022-07-10
Date: Thu, 09 Nov 2023 21:03:45 +0000
Message-ID: <264430.rc1388581114@nixpkgs.nixlore.dev>
In-Reply-To: <264430@nixpkgs.nixlore.dev>
References: <264430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264430#discussion_r1388581114
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keym/default.nix b/pkgs/tools/inputmethods/keym/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, libX11
> +, libXtst
> +, libXi
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```
