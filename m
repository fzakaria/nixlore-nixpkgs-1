From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fg-virgil: 0.17.3 -> 0.18.0, excalifont: init at 0.18.0
Date: Wed, 12 Mar 2025 13:13:14 +0000
Message-ID: <389202.rc1991475139@nixpkgs.nixlore.dev>
In-Reply-To: <389202.patch.f46564fdea61@nixpkgs.nixlore.dev>
References: <389202@nixpkgs.nixlore.dev> <389202.patch.f46564fdea61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389202#discussion_r1991475139
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/excalifont/package.nix b/pkgs/by-name/ex/excalifont/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "excalifont";
> +  version = "0.18.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "excalidraw";
> +    repo = "excalidraw";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
