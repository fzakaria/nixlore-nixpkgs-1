From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrypted: init at 0.127.0
Date: Thu, 16 Jan 2025 17:47:05 +0000
Message-ID: <373883.rc1918961322@nixpkgs.nixlore.dev>
In-Reply-To: <373883.patch.5e51b6f00c26@nixpkgs.nixlore.dev>
References: <373883@nixpkgs.nixlore.dev> <373883.patch.5e51b6f00c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373883#discussion_r1918961322
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrypted/package.nix b/pkgs/by-name/sc/scrypted/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +(buildNpmPackage.override { inherit nodejs; }) rec {
> +  pname = "scrypted";
> +  version = "0.126.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "koush";
> +    repo = "${pname}";
> +    rev = "v${version}";

```suggestion
    repo = "scrypted";
    tag = "v${version}";
```
