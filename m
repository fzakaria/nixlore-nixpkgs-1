From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4.1.1
Date: Wed, 23 Apr 2025 11:01:34 +0000
Message-ID: <400606.rc2055804075@nixpkgs.nixlore.dev>
In-Reply-To: <400606.rc2055791999@nixpkgs.nixlore.dev>
References: <400606@nixpkgs.nixlore.dev> <400606.rc2055791999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400606#discussion_r2055804075
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  graphviz,
> +  pkg-config,
> +  stdenv,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gz-cmake";
> +  version = "4.1.1";
> +  src = fetchFromGitHub {

done
