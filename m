From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shh: init at 2023.12.16
Date: Wed, 17 Apr 2024 13:48:32 +0000
Message-ID: <289715.rc1568879275@nixpkgs.nixlore.dev>
In-Reply-To: <289715.rc1493913670@nixpkgs.nixlore.dev>
References: <289715@nixpkgs.nixlore.dev> <289715.rc1493913670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289715#discussion_r1568879275
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "shh";
> +  version = "2023.12.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "desbma";

Looks like we should use desbma repository if I am not mistaken: https://github.com/desbma/shh

See https://github.com/synacktiv/shh/issues/2

> This repository is a mirror, to view or open issues, please go to the main repository: https://github.com/desbma/shh/issues
