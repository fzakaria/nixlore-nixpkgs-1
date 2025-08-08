From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] embedded-mono-img: init at 0.1.0
Date: Fri, 08 Aug 2025 06:53:52 +0000
Message-ID: <391420.rc2262095187@nixpkgs.nixlore.dev>
In-Reply-To: <391420.patch.fa7ec426b317@nixpkgs.nixlore.dev>
References: <391420@nixpkgs.nixlore.dev> <391420.patch.fa7ec426b317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391420#discussion_r2262095187
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/embedded-mono-img/package.nix b/pkgs/by-name/em/embedded-mono-img/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-6J2x+v52sL1UbggD3dDz7/kIKgfAjiCf4IvD9c6eGYs=";
> +
> +  meta = {
> +    description = "Convert .png images to raw binary for embedded_graphics";
> +    homepage = "https://github.com/kpcyrd/embedded-mono-img";
> +    changelog = "https://github.com/kpcyrd/embedded-mono-img/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/kpcyrd/embedded-mono-img/releases/tag/v${finalAttrs.version}";
```
