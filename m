From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dness: init at 0.5.7
Date: Mon, 18 Aug 2025 23:11:41 +0000
Message-ID: <411007.rc2283681329@nixpkgs.nixlore.dev>
In-Reply-To: <411007.patch.9fb57fd28795@nixpkgs.nixlore.dev>
References: <411007@nixpkgs.nixlore.dev> <411007.patch.9fb57fd28795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411007#discussion_r2283681329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dness/package.nix b/pkgs/by-name/dn/dness/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  name = "dness";
> +  version = "0.5.7";
> +  src = fetchFromGitHub {
> +    owner = "nickbabcock";
> +    repo = "dness";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
