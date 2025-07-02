From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winterreise: init at 2.1
Date: Wed, 02 Jul 2025 19:14:26 +0000
Message-ID: <419741.rc2180802904@nixpkgs.nixlore.dev>
In-Reply-To: <419741.patch.7b7539257072@nixpkgs.nixlore.dev>
References: <419741@nixpkgs.nixlore.dev> <419741.patch.7b7539257072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419741#discussion_r2180802904
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winterreise/package.nix b/pkgs/by-name/wi/winterreise/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  libxcb,
> +  pkg-config,
> +  python314,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "winterreise";
> +  version = "2.0";
> +  src = fetchFromGitHub {

```suggestion

  src = fetchFromGitHub {
```
A bit more spacing between segments
