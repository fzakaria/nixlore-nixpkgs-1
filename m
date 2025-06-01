From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellytui: init at 0.1.5
Date: Sun, 01 Jun 2025 05:03:49 +0000
Message-ID: <410908.rc2118716172@nixpkgs.nixlore.dev>
In-Reply-To: <410908.patch.19ab30919ff0@nixpkgs.nixlore.dev>
References: <410908@nixpkgs.nixlore.dev> <410908.patch.19ab30919ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410908#discussion_r2118716172
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellytui/package.nix b/pkgs/by-name/je/jellytui/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "jellytui";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "tyrantlink";
> +    repo = "jellytui";
> +    rev = "7b10490261672d750af2e3483b88f7daf017afb6";

Also ask them to make a tag, please
