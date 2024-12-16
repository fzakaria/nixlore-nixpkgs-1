From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] display3d: init at 0.2.1
Date: Mon, 16 Dec 2024 23:06:49 +0000
Message-ID: <365657.rc1887690236@nixpkgs.nixlore.dev>
In-Reply-To: <365657.patch.c569f990dfab@nixpkgs.nixlore.dev>
References: <365657@nixpkgs.nixlore.dev> <365657.patch.c569f990dfab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365657#discussion_r1887690236
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/display3d/package.nix b/pkgs/by-name/di/display3d/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  fetchCrate,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "display3d";
> +  version = "0.1.17";
> +
> +  src = fetchCrate {

I don't know if there is anything wrong with `fetchCrate`, so it is your choice, but normally when the source is on GitHub, the source would be fetched from there with `fetchFromGithub`
