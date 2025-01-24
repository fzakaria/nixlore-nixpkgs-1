From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbtools: init at v0.5.0
Date: Fri, 24 Jan 2025 12:54:53 +0000
Message-ID: <374988.rc1928639862@nixpkgs.nixlore.dev>
In-Reply-To: <374988.rc1921581893@nixpkgs.nixlore.dev>
References: <374988@nixpkgs.nixlore.dev> <374988.rc1921581893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374988#discussion_r1928639862
X-GitHub-Login: nicoonoclaste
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

The current PR still uses `rev`
