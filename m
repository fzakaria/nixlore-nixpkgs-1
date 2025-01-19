From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbtools: init at v0.5.0
Date: Sun, 19 Jan 2025 15:43:23 +0000
Message-ID: <374988.rc1921581893@nixpkgs.nixlore.dev>
In-Reply-To: <374988.patch.213fb9b24d18@nixpkgs.nixlore.dev>
References: <374988@nixpkgs.nixlore.dev> <374988.patch.213fb9b24d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374988#discussion_r1921581893
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tb/tbtools/package.nix b/pkgs/by-name/tb/tbtools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tbtools";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "tbtools";
> +    rev = "refs/tags/v${version}";

Wouldn't simple `tag` work better? 
```suggestion
    tag = "v${version}";
```
