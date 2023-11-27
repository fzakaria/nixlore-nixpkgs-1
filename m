From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preserves-tools: init at 4.992.2
Date: Mon, 27 Nov 2023 20:36:41 +0000
Message-ID: <270150.rc1406715213@nixpkgs.nixlore.dev>
In-Reply-To: <270150.patch.475fa8df9cad@nixpkgs.nixlore.dev>
References: <270150@nixpkgs.nixlore.dev> <270150.patch.475fa8df9cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270150#discussion_r1406715213
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/preserves-tools/package.nix b/pkgs/by-name/pr/preserves-tools/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "preserves-tools";
> +  version = "4.992.2";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-1IX6jTAH6qWE8X7YtIka5Z4y70obiVotOXzRnu+Z6a0=";

```suggestion
    hash = "sha256-1IX6jTAH6qWE8X7YtIka5Z4y70obiVotOXzRnu+Z6a0=";
```
