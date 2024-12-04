From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nushellPlugins.hcl: init at 0.100.0
Date: Wed, 04 Dec 2024 16:16:14 +0000
Message-ID: <358184.rc1869877438@nixpkgs.nixlore.dev>
In-Reply-To: <358184.r2479242125@nixpkgs.nixlore.dev>
References: <358184@nixpkgs.nixlore.dev> <358184.r2479242125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358184#discussion_r1869877438
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
> @@ -0,0 +1,42 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nu_plugin_hcl";
> +  version = "0.100.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "yethal";
> +    repo = pname;
> +    rev = "2be6d719a0721981ad4a87931547324271fce5b5";

tag `0.100.0` release on the upstream add use `rev = "refs/tags/v${version}";`
