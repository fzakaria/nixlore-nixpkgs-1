From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlux: init at 0.1.8
Date: Thu, 26 Jun 2025 23:16:17 +0000
Message-ID: <420004.rc2170232491@nixpkgs.nixlore.dev>
In-Reply-To: <420004.patch.56ff6a8f45d5@nixpkgs.nixlore.dev>
References: <420004@nixpkgs.nixlore.dev> <420004.patch.56ff6a8f45d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420004#discussion_r2170232491
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlux/package.nix b/pkgs/by-name/hy/hyprlux/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hyprlux";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "amadejkastelic";
> +    repo = "Hyprlux";
> +    rev = version;

```suggestion
    tag = finalAttrs.version;
```
