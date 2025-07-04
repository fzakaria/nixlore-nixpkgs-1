From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copybara: init at 20250501
Date: Fri, 04 Jul 2025 05:11:18 +0000
Message-ID: <422226.rc2184430872@nixpkgs.nixlore.dev>
In-Reply-To: <422226.patch.745ca03c2dd9@nixpkgs.nixlore.dev>
References: <422226@nixpkgs.nixlore.dev> <422226.patch.745ca03c2dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422226#discussion_r2184430872
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "copybara";
> +  version = "0-unstable-2025-05-01";
> +
> +  src = fetchurl {
> +    url = "https://github.com/google/copybara/releases/download/v20250501/copybara_deploy.jar";

Also, why not use 20250501 as a version string? It's also a legit versioning system (until year 10000 comes 😅)
