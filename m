From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Mon, 23 Sep 2024 11:53:54 +0000
Message-ID: <342487.rc1771264267@nixpkgs.nixlore.dev>
In-Reply-To: <342487.rc1771129641@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.rc1771129641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1771264267
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  inherit version;
> +  pname = "rainfrog";
> +
> +  src = fetchFromGitHub {
> +    owner = "achristmascarl";
> +    repo = "rainfrog";
> +    rev = "v${version}";

It's highly recommended as it prevents branch-tag mismatches.
