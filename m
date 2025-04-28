From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geminicommit: init at 0.1.0, minipom: init at 0.9.4
Date: Mon, 28 Apr 2025 08:32:58 +0000
Message-ID: <331478.rc2063177864@nixpkgs.nixlore.dev>
In-Reply-To: <331478.rc2063175493@nixpkgs.nixlore.dev>
References: <331478@nixpkgs.nixlore.dev> <331478.rc2063175493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331478#discussion_r2063177864
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minipom/package.nix b/pkgs/by-name/mi/minipom/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "minipom";
> +  version = "0.9.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "tfkhdyt";
> +    repo = pname;
> +    rev = "v${version}";

Rather `tag = "v${version}"`
