From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdfried: init at 0.12.1
Date: Fri, 23 May 2025 14:16:59 +0000
Message-ID: <410180.rc2104695927@nixpkgs.nixlore.dev>
In-Reply-To: <410180.patch.e0d3828e91f7@nixpkgs.nixlore.dev>
References: <410180@nixpkgs.nixlore.dev> <410180.patch.e0d3828e91f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410180#discussion_r2104695927
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdfried/package.nix b/pkgs/by-name/md/mdfried/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: rec {
> +  pname = "mdfried";
> +  version = "0.12.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "benjajaja";
> +    repo = "mdfried";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
