From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanri: init at 0.8.1
Date: Mon, 07 Jul 2025 05:38:41 +0000
Message-ID: <422496.rc2189017587@nixpkgs.nixlore.dev>
In-Reply-To: <422496.patch.9acee8ea5cfa@nixpkgs.nixlore.dev>
References: <422496@nixpkgs.nixlore.dev> <422496.patch.9acee8ea5cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422496#discussion_r2189017587
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanri/package.nix b/pkgs/by-name/ka/kanri/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "kanri";
> +  version = "0.8.1";
> +  src = fetchFromGitHub {
> +    owner = "kanriapp";
> +    repo = "kanri";
> +    rev = "app-v${finalAttrs.version}";
> +    sha256 = "sha256-pP+q9AD2WATFYWHFitcrebN8y6iGCyXqmQYXCs9Ytf0=";

```suggestion
    hash = "sha256-pP+q9AD2WATFYWHFitcrebN8y6iGCyXqmQYXCs9Ytf0=";
```
