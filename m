From: "cameroncuttingedge" <cameroncuttingedge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copybara: init at 20250501
Date: Thu, 03 Jul 2025 23:14:13 +0000
Message-ID: <422226.rc2183909841@nixpkgs.nixlore.dev>
In-Reply-To: <422226.patch.745ca03c2dd9@nixpkgs.nixlore.dev>
References: <422226@nixpkgs.nixlore.dev> <422226.patch.745ca03c2dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422226#discussion_r2183909841
X-GitHub-Login: cameroncuttingedge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "copybara";
> +  version = "0-unstable-2025-05-01";
> +
> +  src = fetchurl {
> +    url = "https://github.com/google/copybara/releases/download/v20250501/copybara_deploy.jar";
> +    sha256 = "6ba38dabc9af4822c402174674e0905b19ec7e5a61641911b7d2bf53f645ec80";

Done! Thanks for the feedback 😄
