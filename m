From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-panel-colorizer: init at 0.5.2
Date: Sun, 28 Jul 2024 12:18:49 +0000
Message-ID: <329669.rc1694234990@nixpkgs.nixlore.dev>
In-Reply-To: <329669.patch.d8d48a5a4f5e@nixpkgs.nixlore.dev>
References: <329669@nixpkgs.nixlore.dev> <329669.patch.d8d48a5a4f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329669#discussion_r1694234990
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "plasma-panel-colorizer";
> +  version = "0.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "luisbocanegra";
> +    repo = "plasma-panel-colorizer";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
