From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Tue, 21 Jan 2025 00:21:38 +0000
Message-ID: <370942.rc1922928244@nixpkgs.nixlore.dev>
In-Reply-To: <370942.patch.257eef70a245@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev> <370942.patch.257eef70a245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#discussion_r1922928244
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl-thumb/package.nix b/pkgs/by-name/st/stl-thumb/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "stl-thumb";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "unlimitedbacon";
> +    repo = "stl-thumb";
> +    rev = "v${version}";

rev -> tag
