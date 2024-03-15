From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale-ls: init at 0.3.7
Date: Fri, 15 Mar 2024 15:15:11 +0000
Message-ID: <288450.rc1526442897@nixpkgs.nixlore.dev>
In-Reply-To: <288450.patch.96bda55d8111@nixpkgs.nixlore.dev>
References: <288450@nixpkgs.nixlore.dev> <288450.patch.96bda55d8111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288450#discussion_r1526442897
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "vale-ls";
> +  version = "0.3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "errata-ai";
> +    repo = pname;

Nit: Setting `repo = pname` considered harmful by some. (#277994)
