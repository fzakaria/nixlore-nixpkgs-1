From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colo: init at 0.4.1
Date: Mon, 23 Dec 2024 15:32:02 +0000
Message-ID: <367664.rc1895872656@nixpkgs.nixlore.dev>
In-Reply-To: <367664.patch.0939c4c45c9b@nixpkgs.nixlore.dev>
References: <367664@nixpkgs.nixlore.dev> <367664.patch.0939c4c45c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367664#discussion_r1895872656
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colo/package.nix b/pkgs/by-name/co/colo/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "colo";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Aloso";
> +    repo = "colo";
> +    rev = "v${version}";

`tag = "v${version}"`
