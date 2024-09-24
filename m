From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Tue, 24 Sep 2024 16:54:42 +0000
Message-ID: <342487.rc1773715870@nixpkgs.nixlore.dev>
In-Reply-To: <342487.rc1773706512@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.rc1773706512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1773715870
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  inherit version;
> +  pname = "rainfrog";
> +
> +  src = fetchFromGitHub {
> +    owner = "achristmascarl";
> +    repo = "rainfrog";
> +    rev = "refs/tags/v${version}";

`refs/tags/*` is correct, since this is a Git ref and not a GitHub URL.
