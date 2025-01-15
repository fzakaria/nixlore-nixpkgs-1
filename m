From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: init at 0.10.7
Date: Wed, 15 Jan 2025 08:22:05 +0000
Message-ID: <373754.rc1916119738@nixpkgs.nixlore.dev>
In-Reply-To: <373754.rc1915402917@nixpkgs.nixlore.dev>
References: <373754@nixpkgs.nixlore.dev> <373754.rc1915402917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373754#discussion_r1916119738
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "stalwart-cli";
> +  version = "0.11.1";
> +
> +  src = fetchFromGitHub {

There is an [idea](https://github.com/NixOS/nixpkgs/issues/373687#issuecomment-2590294987) to couple it even more. Maybe this is the better approach?
