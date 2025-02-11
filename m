From: "dandedotdev" <dandedotdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yew-fmt: init at 0.5.3
Date: Tue, 11 Feb 2025 07:12:05 +0000
Message-ID: <380912.rc1950339417@nixpkgs.nixlore.dev>
In-Reply-To: <380912.rc1950137954@nixpkgs.nixlore.dev>
References: <380912@nixpkgs.nixlore.dev> <380912.rc1950137954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380912#discussion_r1950339417
X-GitHub-Login: dandedotdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yew-fmt/package.nix b/pkgs/by-name/ye/yew-fmt/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "yew-fmt";
> +  version = "0.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "its-the-shrimp";
> +    repo = "yew-fmt";
> +    rev = "v${version}";

Potentially resolved in [4f0cfd4](https://github.com/NixOS/nixpkgs/pull/380912/commits/4f0cfd4f374c86df078dbbdfda6d6285b9612c5e). Thank you.
