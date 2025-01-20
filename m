From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbtools: init at v0.5.0
Date: Mon, 20 Jan 2025 03:45:41 +0000
Message-ID: <374988.rc1921754276@nixpkgs.nixlore.dev>
In-Reply-To: <374988.rc1921581893@nixpkgs.nixlore.dev>
References: <374988@nixpkgs.nixlore.dev> <374988.rc1921581893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374988#discussion_r1921754276
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tb/tbtools/package.nix b/pkgs/by-name/tb/tbtools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tbtools";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "tbtools";
> +    rev = "refs/tags/v${version}";

Good point.
