From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangara-companion: init at 0.4.3
Date: Sun, 15 Dec 2024 23:40:56 +0000
Message-ID: <365308.rc1885949180@nixpkgs.nixlore.dev>
In-Reply-To: <365308.patch.4bda7a6e1763@nixpkgs.nixlore.dev>
References: <365308@nixpkgs.nixlore.dev> <365308.patch.4bda7a6e1763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365308#discussion_r1885949180
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tangara-companion/package.nix b/pkgs/by-name/ta/tangara-companion/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tangara-companion";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "haileys";
> +    repo = pname;
> +    rev = "v${version}";

`tag = ...`
